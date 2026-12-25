      * NATIVE151: plain fields (not arrays) of a data structure of the
      * program, read and written in a procedure that runs natively, in
      * a loop: a string, a zoned and a packed number, an integer. Run by
      * NativeRuntimeTest.dataStructureFieldsInProcedures, which expects
      * the same output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE145 (DS = data structure: its fields follow
      * it and share its bytes; 5 = 5 characters; 5 2 = zoned number of
      * 5 digits with 2 decimals; 7P 2 = the same packed) and NATIVE143
      * (PR/PI = prototype/interface of a procedure, P ... B and P ... E
      * = its start and end, its D lines are its local data, VALUE =
      * parameter passed by value, RETURN = its value). EVAL = assignment
      * (+= adds to the target); ADD 1 CNT = CNT + 1; MOVEL 'Z' TXT =
      * 'Z' over the first character of TXT; CLEAR CNT = zero;
      * %SUBST(S:P:N) = N characters of S from P; DO n K ... ENDDO =
      * loop with K from 1 to n; %CHAR = number as text;
      * EVALR = EVAL right-adjusted; 'AB':'ab' XLATE S T = T gets S with
      * A and B replaced by a and b; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DADS              DS
     DTXT                             5
     DQTY                             5  2
     DPK                              7P 2
     DCNT                             3  0
     DEND                             2
     DJ                S              3  0
     DR                S             80    VARYING
     DSUM              PR            80    VARYING
     DpN                             10I 0 VALUE
     DLOC              PR            80    VARYING
     DSTR              PR            80    VARYING
     DpN                             10I 0 VALUE
      * QTY, PK and CNT start from zero, TXT from blanks; END is never
      * changed by the procedure
     C                   EVAL      QTY = 0
     C                   EVAL      PK = 0
     C                   EVAL      CNT = 0
     C                   EVAL      END = '>>'
      * Twice: the fields keep their values from one call to the next.
      * Expected: ZBA  |3.00|6.00|3|0 (and 3 displayed by SUM), then
      * ZBAZB|6.00|12.00|3|0 (and 3), then LOC gives 1.50 and the
      * fields of the program are unchanged: ZBAZB|6.00>>, then STR
      * gives    ab;   bc;   cd; (see STR)
     C                   DO        2             J
     C                   EVAL      R = SUM(3)
     C     R             DSPLY
     C                   ENDDO
     C                   EVAL      R = LOC()
     C     R             DSPLY
     C                   EVAL      R = TXT + '|' + %CHAR(QTY) + END
     C     R             DSPLY
     C                   EVAL      R = STR(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * SUM(n): for K from 1 to n, QTY += K / 2, PK += K, CNT + 1 and
      * the K-th letter before TXT; then MOVEL of Z into TXT, CNT
      * displayed, the fields as text, and CNT cleared
     PSUM              B
     DSUM              PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C                   EVAL      QTY = QTY + K * 0.5
     C                   EVAL      PK += K
     C                   ADD       1             CNT
     C                   EVAL      TXT = %SUBST('ABCDE':K:1) + TXT
     C                   ENDDO
     C                   MOVEL     'Z'           TXT
     C     CNT           DSPLY
     C                   EVAL      OUT = TXT + '|' + %CHAR(QTY) + '|'
     C                             + %CHAR(PK) + '|' + %CHAR(CNT)
     C                   CLEAR                   CNT
     C                   EVAL      OUT = OUT + '|' + %CHAR(CNT)
     C                   RETURN    OUT
     PSUM              E
      * LOC(): its own QTY hides the field of the program: 1.50
     PLOC              B
     DLOC              PI            80    VARYING
     DQTY              S              5  2
     C                   EVAL      QTY = 1.5
     C                   RETURN    %CHAR(QTY)
     PLOC              E
      * STR(n): for K from 1 to n, TXT gets 2 letters from the K-th one
      * right-adjusted by EVALR (   AB), then lowercase by XLATE (   ab).
      * Expected:    ab;   bc;   cd;
     PSTR              B
     DSTR              PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C                   EVALR     TXT = %SUBST('ABCDE':K:2)
     C     'ABCD':'abcd' XLATE     TXT           TXT
     C                   EVAL      OUT = OUT + TXT + ';'
     C                   ENDDO
     C                   RETURN    OUT
     PSTR              E
