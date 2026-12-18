      * Comparison of strings of different lengths (jariko #922)
      * LOOKUP opcode: factor 1 of another type or length than the element is RNF7021 (sev 30), also 'BB' literal, varying(3), varying(10)
     DF5               S              5    INZ('ABC')
     DF3               S              3    INZ('ABC')
     DV10              S             10    VARYING INZ('ABC')
     DVB               S             10    VARYING INZ('ABC  ')
     DVE               S             10    VARYING INZ('')
     DFB               S              3    INZ(' ')
     DFL               S              4    INZ(' ABC')
     DFAB              S              2    INZ('AB')
     DVBB              S             10    VARYING INZ('BB')
     DNAM              S              3    DIM(3)
     DI                S              3  0
     DR                S             50    VARYING
     C                   EVAL      R = 'P1'
     C                   IF        V10 = F5
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        V10 <> F5
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        V10 < F5
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        V10 <= F5
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        V10 > F5
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        V10 >= F5
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     V10           IFEQ      F5
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     V10           IFLT      F5
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     V10           IFGT      F5
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P2'
     C                   IF        F5 = V10
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        F5 <> V10
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        F5 < V10
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        F5 <= V10
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        F5 > V10
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        F5 >= V10
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     F5            IFEQ      V10
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     F5            IFLT      V10
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     F5            IFGT      V10
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P3'
     C                   IF        F3 = F5
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        F3 <> F5
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        F3 < F5
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        F3 <= F5
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        F3 > F5
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        F3 >= F5
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     F3            IFEQ      F5
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     F3            IFLT      F5
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     F3            IFGT      F5
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P4'
     C                   IF        V10 = VB
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        V10 <> VB
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        V10 < VB
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        V10 <= VB
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        V10 > VB
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        V10 >= VB
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     V10           IFEQ      VB
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     V10           IFLT      VB
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     V10           IFGT      VB
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P5'
     C                   IF        VE = FB
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        VE <> FB
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        VE < FB
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        VE <= FB
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        VE > FB
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        VE >= FB
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     VE            IFEQ      FB
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     VE            IFLT      FB
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     VE            IFGT      FB
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P6'
     C                   IF        FAB = F3
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        FAB <> F3
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        FAB < F3
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        FAB <= F3
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        FAB > F3
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        FAB >= F3
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     FAB           IFEQ      F3
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     FAB           IFLT      F3
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     FAB           IFGT      F3
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P7'
     C                   IF        FL = F3
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        FL <> F3
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        FL < F3
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        FL <= F3
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        FL > F3
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        FL >= F3
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     FL            IFEQ      F3
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     FL            IFLT      F3
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     FL            IFGT      F3
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'P8'
     C                   IF        'ABC' = F5
     C                   EVAL      R = R + '-EQ'
     C                   ENDIF
     C                   IF        'ABC' <> F5
     C                   EVAL      R = R + '-NE'
     C                   ENDIF
     C                   IF        'ABC' < F5
     C                   EVAL      R = R + '-LT'
     C                   ENDIF
     C                   IF        'ABC' <= F5
     C                   EVAL      R = R + '-LE'
     C                   ENDIF
     C                   IF        'ABC' > F5
     C                   EVAL      R = R + '-GT'
     C                   ENDIF
     C                   IF        'ABC' >= F5
     C                   EVAL      R = R + '-GE'
     C                   ENDIF
     C     'ABC'         IFEQ      F5
     C                   EVAL      R = R + '-IFEQ'
     C                   ENDIF
     C     'ABC'         IFLT      F5
     C                   EVAL      R = R + '-IFLT'
     C                   ENDIF
     C     'ABC'         IFGT      F5
     C                   EVAL      R = R + '-IFGT'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      R = 'Q1'
     C                   EVAL      I = 0
     C     V10           DOWEQ     F5
     C                   EVAL      I = I + 1
     C                   LEAVE
     C                   ENDDO
     C                   EVAL      R = R + '-DOWEQ' + %CHAR(I)
     C                   EVAL      I = 0
     C     V10           DOUNE     F5
     C                   EVAL      I = I + 1
     C                   IF        I >= 3
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = R + '-DOUNE' + %CHAR(I)
     C     V10           CABEQ     F5            TAGQ1
     C                   EVAL      R = R + '-NOCAB'
     C     TAGQ1         TAG
     C                   SETOFF                                       515253
     C     V10           COMP      F5                                 515253
     C   51              EVAL      R = R + '-COMPHI'
     C   52              EVAL      R = R + '-COMPLO'
     C   53              EVAL      R = R + '-COMPEQ'
     C     R             DSPLY
     C                   EVAL      R = 'Q7'
     C                   EVAL      I = 0
     C     FL            DOWEQ     F3
     C                   EVAL      I = I + 1
     C                   LEAVE
     C                   ENDDO
     C                   EVAL      R = R + '-DOWEQ' + %CHAR(I)
     C                   EVAL      I = 0
     C     FL            DOUNE     F3
     C                   EVAL      I = I + 1
     C                   IF        I >= 3
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = R + '-DOUNE' + %CHAR(I)
     C     FL            CABEQ     F3            TAGQ7
     C                   EVAL      R = R + '-NOCAB'
     C     TAGQ7         TAG
     C                   SETOFF                                       515253
     C     FL            COMP      F3                                 515253
     C   51              EVAL      R = R + '-COMPHI'
     C   52              EVAL      R = R + '-COMPLO'
     C   53              EVAL      R = R + '-COMPEQ'
     C     R             DSPLY
     C                   EVAL      R = 'LK'
     C                   EVAL      NAM(2) = 'BB'
     C                   EVAL      I = %LOOKUP('BB':NAM)
     C                   EVAL      R = R + '-BIF' + %CHAR(I)
     C                   EVAL      I = %LOOKUP(VBB:NAM)
     C                   EVAL      R = R + '-BIFV' + %CHAR(I)
     C     R             DSPLY
     C                   SETON                                        LR
