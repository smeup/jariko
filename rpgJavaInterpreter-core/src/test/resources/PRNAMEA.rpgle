     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Proof (jariko, procedure cache by name): PRNAMEA and PRNAMEB each define WHO and OUTER.
      * Expected: own WHO gives FROM_A, the ones of PRNAMEB give FROM_B, then FROM_A again here.
      * jariko develop today: FROM_A everywhere (the first cached procedure wins).
     D WHO             PR            10
     D OUTER           PR            10
     D PGM             S             20    INZ('PRNAMEB')
     D RES             S             10
     D NEST            S             10
     D M1              S             30
     D M2              S             30
     D M3              S             30
     D M4              S             30
     C                   EVAL      M1='A1 '+WHO()
     C     M1            DSPLY
     C                   CALL      PGM
     C                   PARM                    RES
     C                   PARM                    NEST
     C                   EVAL      M2='B1 '+RES
     C     M2            DSPLY
     C                   EVAL      M3='B2 NESTED '+NEST
     C     M3            DSPLY
     C                   EVAL      M4='A2 NESTED '+OUTER()
     C     M4            DSPLY
     C                   SETON                                        LR
     PWHO              B
     D WHO             PI            10
     C                   RETURN    'FROM_A'
     PWHO              E
     POUTER            B
     D OUTER           PI            10
     C                   RETURN    WHO()
     POUTER            E
