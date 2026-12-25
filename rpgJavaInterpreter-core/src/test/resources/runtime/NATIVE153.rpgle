      * NATIVE153: qualified names of data structure fields (DS.FIELD)
      * of the program, read, assigned, compared and given to %CHAR in
      * procedures that run natively, in loops. Run by
      * NativeRuntimeTest.qualifiedFieldsInProcedures, which expects the
      * same output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE120 (QUALIFIED = fields named DS.FIELD;
      * LIKEDS(Q1) = a second structure with the fields of Q1 and its own
      * storage; 5 0 = zoned number of 5 digits, 5P 2 = packed with 2
      * decimals, 3 = 3 characters) and NATIVE143 (PR/PI = prototype and
      * interface of a procedure, P ... B and P ... E = its start and
      * end, its D lines are its local data, VALUE = parameter passed by
      * value, RETURN = its value). EVAL = assignment (+= adds);
      * %SUBST(S:P:N) = N characters of S from P; DO n K ... ENDDO =
      * loop with K from 1 to n; IF ... ENDIF = condition; %CHAR =
      * number as text; DSPLY = the output the test asserts on; SETON LR
      * = end of program.
     DQ1               DS                  QUALIFIED
     D N1                             5  0
     D D1                             7  2
     D P1                             5P 2
     D T1                             3
     DL1               DS                  LIKEDS(Q1)
     DJ                S              3  0
     DR                S             80    VARYING
     DACC              PR            80    VARYING
     DpN                             10I 0 VALUE
     DCMP              PR            80    VARYING
      * The fields start from zero and blanks, L1.N1 from 10
     C                   EVAL      Q1.N1 = 0
     C                   EVAL      Q1.D1 = 0
     C                   EVAL      Q1.P1 = 0
     C                   EVAL      L1.N1 = 10
      * Twice: the fields keep their values from one call to the next.
      * Expected: 6|1.50|3.00|CBA, then 12|3.00|6.00|CBA, then CMP
      * gives 12>10|CBA (see CMP), and the main program reads 12 3.00
     C                   DO        2             J
     C                   EVAL      R = ACC(3)
     C     R             DSPLY
     C                   ENDDO
     C                   EVAL      R = CMP()
     C     R             DSPLY
     C                   EVAL      R = %CHAR(Q1.N1) + ' ' + %CHAR(Q1.D1)
     C     R             DSPLY
     C                   SETON                                        LR
      * ACC(n): for K from 1 to n, Q1.N1 += K, Q1.D1 grows by K / 4,
      * Q1.P1 by K / 2, and the K-th letter goes before Q1.T1 (cut to 3
      * characters); then the fields as text
     PACC              B
     DACC              PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     C                   DO        pN            K
     C                   EVAL      Q1.N1 += K
     C                   EVAL      Q1.D1 = Q1.D1 + K * 0.25
     C                   EVAL      Q1.P1 += K * 0.5
     C                   EVAL      Q1.T1 = %SUBST('ABCDE':K:1) + Q1.T1
     C                   ENDDO
     C                   RETURN    %CHAR(Q1.N1) + '|' + %CHAR(Q1.D1) + '|'
     C                             + %CHAR(Q1.P1) + '|' + Q1.T1
     PACC              E
      * CMP(): L1 (the LIKEDS copy, own storage) gets the text of Q1;
      * Q1.N1 compared with L1.N1 (10), the texts compared.
      * Expected: 12>10|CBA
     PCMP              B
     DCMP              PI            80    VARYING
     DOUT              S             80    VARYING
     C                   EVAL      L1.T1 = Q1.T1
     C                   IF        Q1.N1 > L1.N1
     C                   EVAL      OUT = %CHAR(Q1.N1) + '>' + %CHAR(L1.N1)
     C                   ENDIF
     C                   IF        Q1.T1 = L1.T1
     C                   EVAL      OUT = OUT + '|' + L1.T1
     C                   ENDIF
     C                   RETURN    OUT
     PCMP              E
