     D F               S             10
     D M               S             10
     D OUT             S             50
     D MSG             S             50
     D P               S              5P 2 INZ(1.25)
     D Z               S              5P 2 INZ(-2.5)
     D N               S             10P 0 INZ(7)
     D V               S             10    VARYING INZ('ab')
     D C               S              5    INZ('cd')
     D A               S              3    INZ('arr')
     C                   EVAL      F='LIS1'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079A'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPA 1 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS2'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079A'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPA 2 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS1'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079B'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPB 1 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS2'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079B'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPB 2 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS1'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079C'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPC 1 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS2'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079C'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPC 2 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS1'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079D'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPD 1 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   EVAL      F='LIS2'
     C                   EVAL      M='POS'
     C                   CALL      'IBMI1079D'
     C                   PARM                    F
     C                   PARM                    M
     C                   PARM                    OUT
     C                   EVAL      MSG='EPD 2 '+%TRIM(OUT)+' '+F
     C     MSG           DSPLY
     C                   CALL      'IBMI1079E'
     C                   PARM                    P
     C                   PARM                    Z
     C                   PARM                    N
     C                   PARM                    C
     C                   PARM                    A
     C                   PARM                    OUT
     C                   EVAL      MSG='EPE 1 '+OUT
     C     MSG           DSPLY
     C                   EVAL      MSG='EPN '+%CHAR(P)+'/'+%CHAR(Z)+'/'+%CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG='EPV '+C+'/'+A
     C     MSG           DSPLY
     C                   CALL      'IBMI1079E'
     C                   PARM                    P
     C                   PARM                    Z
     C                   PARM                    N
     C                   PARM                    C
     C                   PARM                    A
     C                   PARM                    OUT
     C                   EVAL      MSG='EPE 2 '+OUT
     C     MSG           DSPLY
     C                   EVAL      MSG='EPN '+%CHAR(P)+'/'+%CHAR(Z)+'/'+%CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG='EPV '+C+'/'+A
     C     MSG           DSPLY
     C                   CALL      'IBMI1079E'
     C                   PARM                    P
     C                   PARM                    Z
     C                   PARM                    N
     C                   PARM                    C
     C                   PARM                    A
     C                   PARM                    OUT
     C                   EVAL      MSG='EPE 3 '+OUT
     C     MSG           DSPLY
     C                   EVAL      MSG='EPN '+%CHAR(P)+'/'+%CHAR(Z)+'/'+%CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG='EPV '+C+'/'+A
     C     MSG           DSPLY
     C                   SETON                                        LR
