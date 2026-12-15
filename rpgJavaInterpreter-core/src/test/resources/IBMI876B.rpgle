     D I20             S             20I 0
     D U20             S             20U 0
     D I5              S              5I 0
     D U5              S              5U 0
     D I3              S              3I 0
     D B4              S              4B 0
     DR                S             20
     C                   EVAL      R = %CHAR(%LEN(I20))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(U20))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(I5))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(U5))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(I3))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LEN(B4))
     C     R             DSPLY
     C                   SETON                                        LR
