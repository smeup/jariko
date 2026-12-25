      * NATIVE237: EVAL into numbers with a division inside a larger expression,
      * and /=, natively. Run by NativeRuntimeTest. evalNestedDivisions, which
      * checks the same output on both runtimes and that no statement is handed
      * to the old runtime (but the CALLP of P3 when the test keeps CALLP inside
      * procedures there). As in the old runtime, a division inside a larger
      * expression is computed to 34 digits (MathContext.DECIMAL128), then the
      * whole result is truncated to the decimals of the target, or rounded by
      * EVAL(H) (issue #934). X /= C is the division X / C, computed to 34
      * digits too. Targets: a variable (X, Y), a field of a data structure (F),
      * a field of a qualified data structure (DS2.Q) and array elements (ARR).
      * Values are negative with decimals at the first pass of the loop,
      * positive at the second. The main program then calls P1, which declares
      * locals Y and F and calls P2 in an expression: P2 assigns the Y and F of
      * the program, not the locals of P1. P3 does the same through CALLP: P3 is
      * native; with the test hook it runs on the old runtime, which compiles it
      * alone, with P2.
      *
      * RPG notes: fixed format, D = declarations (DS = data
      * structure, QUALIFIED = its fields are named DS2.Q;
      * DIM(n) = array of n elements; 7 2 = a number of 7
      * digits with 2 decimals), C = code. DO n K ... ENDDO =
      * loop with K from 1 to n; EVAL = assignment (EVAL(H)
      * rounds); %CHAR = number as text (without leading zeros,
      * '-' when negative); DSPLY = displayed output (what the
      * test checks); SETON LR = end. Procedures: see
      * NATIVE143.
     D DS1             DS
     D  F                             7  2
     D DS2             DS                  QUALIFIED
     D  Q                             7  2
     DA                S              7  2 INZ(-10.15)
     DB                S              5  0 INZ(10)
     DC                S              5  0 INZ(3)
     DX                S              7  2
     DY                S              7  3
     DK                S              5  0
     DJ                S              5  0
     DARR              S              7  2 DIM(2)
     DR                S            200    VARYING
     DP1               PR             5  0
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * Into variables: the quotient (34 digits) added, multiplied,
      * then truncated, or rounded by (H)
     C                   EVAL      X = A + B / C
     C                   EVAL(H)   Y = B / C * A
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y)
     C                   EVAL      X /= C
     C                   EVAL      R = R + ' ' + %CHAR(X)
      * Into fields of data structures
     C                   EVAL      F = A - B / C
     C                   EVAL      F -= 1 / C + 1
     C                   EVAL      DS2.Q = (A + B) / C * 2
     C                   EVAL      R = R + ' ' + %CHAR(F) + ' '
     C                             + %CHAR(DS2.Q)
      * Into array elements
     C                   EVAL      ARR(K) = A * 2 / C
     C                   EVAL      ARR(K) /= C
     C                   EVAL      ARR(3 - K) -= 2 / C + A
     C                   EVAL      R = R + ' ' + %CHAR(ARR(1)) + ' '
     C                             + %CHAR(ARR(2))
     C     R             DSPLY
      * P1 and P3 add B / C + 1 to Y and F through P2
     C                   EVAL      J = P1()
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: locals Y and F, then P2 called in an expression
     PP1               B
     DP1               PI             5  0
     DY                S              7  3 INZ(1)
     DF                S              7  2 INZ(1)
     C                   EVAL      J = P2()
     C                   RETURN    Y + F
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DY                S              7  3 INZ(1)
     DF                S              7  2 INZ(1)
     C                   CALLP     P2()
     PP3               E
      * P2: adds B / C + 1 to Y and F of the program, returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL      Y = Y + B / C + 1
     C                   EVAL      F += B / C + 1
     C                   RETURN    0
     PP2               E
