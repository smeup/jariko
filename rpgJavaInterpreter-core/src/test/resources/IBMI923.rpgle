     H DFTACTGRP(*NO)
      * RESET in a procedure (jariko #923)
      * C1: INNER resets the global X while its caller OUTER has a local X
      * C2: a procedure resets its own local
      * C3: a procedure resets a global with no name clash
      * C4: OUTER resets its own local X
     DX                S              3  0 INZ(1)
     DG                S              3  0 INZ(4)
     DR                S             30    VARYING
     DOUTER            PR
     DINNER            PR
     DLOCRES           PR
     DGLBRES           PR
     C                   EVAL      X = 9
     C                   CALLP     OUTER()
     C                   EVAL      R = 'C1-program X=' + %CHAR(X)
     C     R             DSPLY
     C                   CALLP     LOCRES()
     C                   EVAL      G = 6
     C                   CALLP     GLBRES()
     C                   EVAL      R = 'C3-program G=' + %CHAR(G)
     C     R             DSPLY
     C                   SETON                                        LR
     POUTER            B
     DOUTER            PI
     DX                S              3  0 INZ(5)
     DR                S             30    VARYING
     C                   EVAL      X = 7
     C                   CALLP     INNER()
     C                   EVAL      R = 'C1-OUTER X=' + %CHAR(X)
     C     R             DSPLY
     C                   RESET                   X
     C                   EVAL      R = 'C4-OUTER X=' + %CHAR(X)
     C     R             DSPLY
     POUTER            E
     PINNER            B
     DINNER            PI
     C                   RESET                   X
     PINNER            E
     PLOCRES           B
     DLOCRES           PI
     DY                S              3  0 INZ(3)
     DR                S             30    VARYING
     C                   EVAL      Y = 8
     C                   RESET                   Y
     C                   EVAL      R = 'C2-LOCRES Y=' + %CHAR(Y)
     C     R             DSPLY
     PLOCRES           E
     PGLBRES           B
     DGLBRES           PI
     C                   RESET                   G
     PGLBRES           E
