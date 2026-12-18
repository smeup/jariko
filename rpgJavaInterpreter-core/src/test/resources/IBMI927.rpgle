     H DFTACTGRP(*NO)
      * A global array read in a procedure (jariko #927)
     DARR              S              3    DIM(3)
     DNUM              S              3  0 DIM(3)
     DIDX              S              3  0 DIM(2)
     DG                S             10I 0 INZ(3)
     DR                S             40    VARYING
     DGETLOC           PR             3
     DGETLIT           PR             3
     DGETGLB           PR             3
     DGETPRM           PR             3
     DP                              10I 0 VALUE
     DGETEXP           PR            20    VARYING
     DGETNUM           PR             5  0
     DGETIF            PR             3
     DGETIDX           PR             3
     DSHADOW           PR             3
     DSETARR           PR
     C                   EVAL      ARR(1) = 'AA'
     C                   EVAL      ARR(2) = 'BB'
     C                   EVAL      ARR(3) = 'CC'
     C                   EVAL      NUM(1) = 10
     C                   EVAL      NUM(2) = 20
     C                   EVAL      NUM(3) = 30
     C                   EVAL      IDX(1) = 3
     C                   EVAL      R = 'C1-' + GETLOC()
     C     R             DSPLY
     C                   EVAL      R = 'C2-' + GETLIT()
     C     R             DSPLY
     C                   EVAL      R = 'C3-' + GETGLB()
     C     R             DSPLY
     C                   EVAL      R = 'C4-' + GETPRM(1)
     C     R             DSPLY
     C                   EVAL      R = 'C5-' + GETEXP()
     C     R             DSPLY
     C                   EVAL      R = 'C6-' + %CHAR(GETNUM())
     C     R             DSPLY
     C                   EVAL      R = 'C7-' + GETIF()
     C     R             DSPLY
     C                   EVAL      R = 'C8-' + GETIDX()
     C     R             DSPLY
     C                   EVAL      R = 'C9-' + SHADOW() + '-' + ARR(1)
     C     R             DSPLY
     C                   CALLP     SETARR()
     C                   EVAL      R = 'C10-' + ARR(2)
     C     R             DSPLY
     C                   SETON                                        LR
      * C1 local index
     PGETLOC           B
     DGETLOC           PI             3
     DI                S             10I 0
     DX                S              3
     C                   EVAL      I = 2
     C                   EVAL      X = ARR(I)
     C                   RETURN    X
     PGETLOC           E
      * C2 literal index
     PGETLIT           B
     DGETLIT           PI             3
     C                   RETURN    ARR(2)
     PGETLIT           E
      * C3 global index
     PGETGLB           B
     DGETGLB           PI             3
     C                   RETURN    ARR(G)
     PGETGLB           E
      * C4 parameter index
     PGETPRM           B
     DGETPRM           PI             3
     DP                              10I 0 VALUE
     C                   RETURN    ARR(P)
     PGETPRM           E
      * C5 nested in an expression
     PGETEXP           B
     DGETEXP           PI            20    VARYING
     DI                S             10I 0 INZ(3)
     C                   RETURN    %TRIM(ARR(I)) + '/' + %TRIM(ARR(I - 1))
     PGETEXP           E
      * C6 numeric global array in arithmetic
     PGETNUM           B
     DGETNUM           PI             5  0
     DI                S             10I 0 INZ(2)
     C                   RETURN    NUM(I) * 2 + NUM(1)
     PGETNUM           E
      * C7 in a condition
     PGETIF            B
     DGETIF            PI             3
     DI                S             10I 0 INZ(2)
     C                   IF        ARR(I) = 'BB'
     C                   RETURN    'YES'
     C                   ENDIF
     C                   RETURN    'NO'
     PGETIF            E
      * C8 index from a global array element
     PGETIDX           B
     DGETIDX           PI             3
     C                   RETURN    ARR(IDX(1))
     PGETIDX           E
      * C9 a local array with the same name hides the global one
     PSHADOW           B
     DSHADOW           PI             3
     DARR              S              3    DIM(3)
     C                   EVAL      ARR(1) = 'LL'
     C                   RETURN    ARR(1)
     PSHADOW           E
      * C10 write into the global array
     PSETARR           B
     DSETARR           PI
     DI                S             10I 0 INZ(2)
     C                   EVAL      ARR(I) = 'ZZ'
     PSETARR           E
