      * NATIVE251: RESET, inside procedures, of variables of the program, run by
      * NativeRuntimeTest.resetProgramDataInProcedures, which expects the same
      * output on both runtimes. A procedure resets a name it does not declare
      * to the initial value (INZ) of the variable of the program of that name,
      * never to a local of its caller with that name (issue #923). CHG changes
      * X (a number with decimals, negative at start), S (a string) and DS1 (a
      * data structure), then resets them; it returns X after its RESET. Q and R
      * have a local X: Q calls CHG in an expression (CHG must reset the X of
      * the program, not the X of Q). RP, with a local X too (native; on the old
      * runtime when the test keeps CALLP inside procedures there), calls RSN,
      * which only resets X, in an expression (RSN must reset the X of the
      * program, not the X of RP).
      *
      * RPG notes: fixed format, D = declarations (S =
      * standalone variable, DS = data structure; 7 2 = a
      * number of 7 digits, 2 of them decimals; INZ =
      * initial value), C = code. DO n K ... ENDDO = loop
      * with K from 1 to n; EVAL = assignment; RESET =
      * back to the initial value; %CHAR = number as text;
      * DSPLY = displayed output (what the test checks);
      * SETON LR = end. P ... B and P ... E = start and
      * end of a procedure (PR = its prototype, PI = its
      * interface, RETURN = its value, CALLP = call of a
      * procedure).
     D DS1             DS
     D  F1                            5  1 INZ(-2.5)
     D  F2                            4    INZ('DS')
     DX                S              7  2 INZ(-1.25)
     DS                S             10    INZ('AB')
     DK                S              5  0
     DL                S              7  2
     DR                S             50    VARYING
     DCHG              PR             7  2
     DQ                PR             7  2
     DRP               PR
     DRSN              PR             1  0
     DNOP              PR
      * In a loop: the program changes X, S and F1, CHG resets them
     C     1             DO        3             K
     C                   EVAL      X = K * 10.5
     C                   EVAL      S = 'LOOP'
     C                   EVAL      F1 = K
     C                   EVAL      L = CHG()
     C                   EVAL      R = %CHAR(L) + ' ' + %CHAR(X) + ' '
     C                             + %TRIM(S) + ' ' + %CHAR(F1) + ' ' + F2
     C     R             DSPLY
     C                   ENDDO
      * Q: its local X stays 7, the X of the program is reset
     C                   EVAL      X = 99
     C                   EVAL      L = Q()
     C                   EVAL      R = %CHAR(L) + ' ' + %CHAR(X)
     C     R             DSPLY
      * RP: its local X (6) in R, then the X of the program, reset
     C                   EVAL      X = 98
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(X)
     C     R             DSPLY
     C                   SETON                                        LR
      * CHG: changes X, S and DS1, then resets them; returns X (-1.25)
     PCHG              B
     DCHG              PI             7  2
     C                   EVAL      X = X + 3
     C                   EVAL      S = 'CHG'
     C                   EVAL      F2 = 'XX'
     C                   RESET                   X
     C                   RESET                   S
     C                   RESET                   DS1
     C                   RETURN    X
     PCHG              E
      * Q: a local X (7), then CHG in an expression; returns its X
      * plus the value of CHG (7 - 1.25 = 5.75)
     PQ                B
     DQ                PI             7  2
     DX                S              7  2 INZ(7)
     C                   EVAL      X = X + CHG()
     C                   RETURN    X
     PQ                E
      * RP: a local X (5 + 1), then RSN in an expression; R of the program gets
      * the X of RP, still 6. NOP, called by CALLP, does nothing (RP runs on the
      * old runtime when the test keeps CALLP in procedures there)
     PRP               B
     DRP               PI
     DX                S              7  2 INZ(5)
     DJ                S              1  0
     C                   EVAL      X = X + 1
     C                   EVAL      J = RSN()
     C                   EVAL      R = %CHAR(X)
     C                   CALLP     NOP()
     PRP               E
      * RSN: resets the X of the program, returns 0
     PRSN              B
     DRSN              PI             1  0
     C                   RESET                   X
     C                   RETURN    0
     PRSN              E
     PNOP              B
     DNOP              PI
     PNOP              E
