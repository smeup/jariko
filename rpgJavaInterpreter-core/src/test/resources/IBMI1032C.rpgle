      * jariko #1032: the order of a data structure holding a packed number is
      * refused, not answered wrong. Run by Ibmi1032Test, which expects the error.
     DP1               DS
     D P1F                            3P 0
     C                   EVAL      P1F = 500
     C                   IF        P1 > *BLANKS
     C     'gt'          DSPLY
     C                   ENDIF
     C                   SETON                                        LR
