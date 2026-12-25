      * NATIVE239: EVAL into numeric locals of a procedure with a division
      * inside a larger expression, and /=, natively. Run by
      * NativeRuntimeTest.evalNestedDivisionsIntoLocals, which checks the same
      * output on both runtimes and that no statement of the main program is
      * handed to the old runtime (but the CALLP of P3 when the test keeps CALLP
      * inside procedures there; EVAL J = P1(A) and J = P4() stay native only
      * when P1 and P4 run natively). As in the old runtime, a division inside a
      * larger expression is computed to 34 digits (MathContext.DECIMAL128),
      * then the whole result is truncated to the decimals of the local, or
      * rounded by EVAL(H) (issue #934). L /= C is the division L / C, computed
      * to 34 digits too. P1 writes its locals L, Y and M; the program has a Y
      * too, which P1 does not change. P1 is called from the main program, from
      * P4 (native, with locals L, Y and C of its own) and from P3 (native; with
      * the test hook on the old runtime, which compiles it alone, with P1).
      * Values are negative with decimals at the first pass of the loop,
      * positive at the second.
      *
      * RPG notes: fixed format, D = declarations (S =
      * standalone variable; 7 2 = a number of 7 digits with 2
      * decimals; INZ = initial value; VARYING = string of
      * varying length; PR = prototype of a procedure, PI = its
      * interface, VALUE = parameter passed by value), C = code.
      * P ... B and P ... E = start and end of a procedure,
      * whose D lines are its own (local) data, set to their
      * initial value at each call. DO n K ... ENDDO = loop with
      * K from 1 to n; EVAL = assignment (EVAL(H) rounds); %CHAR
      * = number as text (without leading zeros, '-' when
      * negative); RETURN = the value of the procedure; DSPLY =
      * displayed output (what the test checks); SETON LR = end
      * of program.
     DA                S              7  2 INZ(-10.15)
     DB                S              5  0 INZ(10)
     DC                S              5  0 INZ(3)
     DY                S              7  3 INZ(5)
     DK                S              5  0
     DJ                S              7  2
     DR                S            200    VARYING
     DP1               PR             7  2
     D N                              7  2 VALUE
     DP3               PR
     DP4               PR             7  2
     C     1             DO        2             K
      * P1 called by the main program: R holds its locals L, Y, M
     C                   EVAL      J = P1(A)
     C                   EVAL      R = R + ' / ' + %CHAR(J) + ' '
     C                             + %CHAR(Y)
     C     R             DSPLY
      * P1 called by P4, a native procedure with locals L, Y and C
     C                   EVAL      J = P4()
     C                   EVAL      R = R + ' / ' + %CHAR(J) + ' '
     C                             + %CHAR(Y)
     C     R             DSPLY
      * P1 called by P3, (on the old runtime with the hook)
     C                   CALLP     P3()
     C                   EVAL      R = R + ' / ' + %CHAR(J) + ' '
     C                             + %CHAR(Y)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: divisions into its locals L (7 2), Y (7 3, named as a
      * variable of the program) and M (5 0); R shows them; returns L
     PP1               B
     DP1               PI             7  2
     D N                              7  2 VALUE
     DL                S              7  2
     DY                S              7  3 INZ(1)
     DM                S              5  0
     C                   EVAL      L = N + B / C
     C                   EVAL      L /= C
     C                   EVAL(H)   Y = N / C * 2 + Y
     C                   EVAL      M = L * 10 / C
     C                   EVAL      M -= N / C + 1
     C                   EVAL      R = %CHAR(L) + ' ' + %CHAR(Y) + ' '
     C                             + %CHAR(M)
     C                   RETURN    L
     PP1               E
      * P4: locals named as those of P1 (and C as the program's); P1
      * still uses its own locals and the C of the program
     PP4               B
     DP4               PI             7  2
     DL                S              7  2 INZ(-0.5)
     DY                S              7  3 INZ(-1)
     DC                S              5  0 INZ(7)
     C                   EVAL      L = P1(L * 4)
     C                   RETURN    L + Y + C
     PP4               E
      * P3: as P4, P1 by CALLP too (old runtime with the test hook)
     PP3               B
     DP3               PI
     DL                S              7  2 INZ(2.5)
     DY                S              7  3 INZ(-1)
     DC                S              5  0 INZ(7)
     C                   CALLP     P1(L)
     C                   EVAL      J = P1(L * -2) + Y + C
     PP3               E
