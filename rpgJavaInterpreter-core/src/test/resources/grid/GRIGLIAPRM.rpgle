      * GRIGLIAPRM - callee of the parameter cases
     DC5               S              5
     DP72              S              7P 2
     DDSX              DS
     DS1                              3
     DS2                              3
     C     *ENTRY        PLIST
     C                   PARM                    C5
     C                   PARM                    P72
     C                   PARM                    DSX
     C                   EVAL      C5 = %TRIM(C5) + '+'
     C                   ADD       1             P72
     C                   EVAL      S1 = S2
     C                   SETON                                        LR
