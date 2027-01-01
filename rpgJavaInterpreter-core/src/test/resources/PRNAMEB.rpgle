     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko, procedure cache by name): WHO and OUTER have the same names as in PRNAMEA.
      * Each program must run its own copy. Called by PRNAMEA; compile it first.
     D WHO             PR            10
     D OUTER           PR            10
     D RES             S             10
     D NEST            S             10
     D M0              S             30
     C     *ENTRY        PLIST
     C                   PARM                    RES
     C                   PARM                    NEST
     C                   IF        %PARMS>0
     C                   EVAL      RES=WHO()
     C                   EVAL      NEST=OUTER()
     C                   ELSE
     C                   EVAL      M0='B0 run alone '+WHO()
     C     M0            DSPLY
     C                   ENDIF
     C                   SETON                                        LR
     PWHO              B
     D WHO             PI            10
     C                   RETURN    'FROM_B'
     PWHO              E
     POUTER            B
     D OUTER           PI            10
     C                   RETURN    WHO()
     POUTER            E
