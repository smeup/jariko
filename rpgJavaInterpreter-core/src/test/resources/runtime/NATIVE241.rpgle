      * NATIVE241: EVAL into numeric variables of the program, from a procedure,
      * with a division inside a larger expression, and /=, natively. Run by
      * NativeRuntimeTest. evalNestedDivisionsIntoProgramFromProcedure, which
      * checks the same output on both runtimes and that no statement of the
      * main program is handed to the old runtime (but the CALLP of P3 when the
      * test keeps CALLP inside procedures there; EVAL J = P1(A) and J = P4()
      * stay native only when P1 and P4 run natively). As in the old runtime, a
      * division inside a larger expression is computed to 34 digits
      * (MathContext.DECIMAL128), then the whole result is truncated to the
      * decimals of the target, or rounded by EVAL(H) (issue #934). T /= C is
      * the division T / C, computed to 34 digits too. P1 writes the variables
      * T, U and W of the program. P1 is called from the main program, from P4
      * (native, with locals T, U and C of its own, which P1 does not see) and
      * from P3 (native; with the test hook on the old runtime, which compiles
      * it alone, with P1). Values are negative with decimals at the first pass
      * of the loop, positive at the second.
      *
      * RPG notes: fixed format, D = declarations (S =
      * standalone variable; 9 3 = a number of 9 digits
      * with 3 decimals; INZ = initial value; VARYING =
      * string of varying length; PR = prototype of a
      * procedure, PI = its interface, VALUE = parameter
      * passed by value), C = code. P ... B and P ... E =
      * start and end of a procedure, whose D lines are its
      * own (local) data, set to their initial value at
      * each call. DO n K ... ENDDO = loop with K from 1 to
      * n; EVAL = assignment (EVAL(H) rounds); %CHAR =
      * number as text (without leading zeros, '-' when
      * negative); RETURN = the value of the procedure;
      * DSPLY = displayed output (what the test checks);
      * SETON LR = end of program.
     DA                S              7  2 INZ(-10.15)
     DB                S              5  0 INZ(10)
     DC                S              5  0 INZ(3)
     DT                S              9  3
     DU                S              7  2 INZ(5)
     DW                S              5  0
     DK                S              5  0
     DJ                S              7  2
     DR                S            200    VARYING
     DP1               PR             7  2
     D N                              7  2 VALUE
     DP3               PR
     DP4               PR             7  2
     C     1             DO        2             K
      * P1 called by the main program
     C                   EVAL      J = P1(A)
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(T) + ' '
     C                             + %CHAR(U) + ' ' + %CHAR(W)
     C     R             DSPLY
      * P1 called by P4, a native procedure with locals T, U and C
     C                   EVAL      J = P4()
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(T) + ' '
     C                             + %CHAR(U) + ' ' + %CHAR(W)
     C     R             DSPLY
      * P1 called by P3, (on the old runtime with the hook)
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(T) + ' '
     C                             + %CHAR(U) + ' ' + %CHAR(W)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: divisions into T (9 3), U (7 2) and W (5 0) of the program;
      * returns T plus its parameter
     PP1               B
     DP1               PI             7  2
     D N                              7  2 VALUE
     C                   EVAL      T = N + B / C
     C                   EVAL      T /= C
     C                   EVAL(H)   U = N / C * 2 + U
     C                   EVAL      W = T * 10 / C
     C                   EVAL      W -= N / C + 1
     C                   RETURN    T + N
     PP1               E
      * P4: locals named as the variables P1 writes (and C as the
      * program's); P1 still writes those of the program, uses the C of
      * the program, and P4 returns its own T, U and C
     PP4               B
     DP4               PI             7  2
     DT                S              9  3 INZ(-0.5)
     DU                S              7  2 INZ(-1)
     DC                S              5  0 INZ(7)
     C                   EVAL      T = P1(T * 4)
     C                   RETURN    T + U + C
     PP4               E
      * P3: as P4, P1 by CALLP too (old runtime with the test hook)
     PP3               B
     DP3               PI
     DT                S              9  3 INZ(2.5)
     DU                S              7  2 INZ(-1)
     DC                S              5  0 INZ(7)
     C                   CALLP     P1(T)
     C                   EVAL      J = P1(T * -2) + U + C
     PP3               E
