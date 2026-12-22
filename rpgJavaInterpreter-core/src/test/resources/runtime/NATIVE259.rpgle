      * NATIVE259: %ABS inside larger numeric expressions, run by
      * NativeRuntimeTest.absoluteValuesInExpressions, which expects
      * the same output on both runtimes. The old runtime computes
      * %ABS on the decimal value (issue #956): the result has the
      * decimals of its operand (ABS of -7 is 7), and a number of
      * more than 15 digits keeps all of them. %CHAR shows those
      * decimals; a division divides with 34 digits; %LEN gives the
      * digits of the expression (issue #926); EVAL(H) rounds.
      * An element out of the array inside %ABS fails (MONITOR shows
      * 'ERR').
      * ABSP, a procedure, reads the array PA, the index I and X of the program
      * and writes N of the program; Q and RP call it with locals named I and X:
      * ABSP must use the I and X of the program. Q calls it in an expression,
      * RP by CALLP (RP is native; the test also runs RP on the old runtime,
      * keeping CALLP inside procedures there).
      *
      * RPG notes: fixed format, D = declarations (DIM(n) = array of
      * n elements; 7 2 = a number of 7 digits, 2 of them decimals;
      * INZ = initial value), C = code. DO n K ... ENDDO = loop with K
      * from 1 to n; EVAL = assignment (EVAL(H) rounds; AR -= x
      * subtracts x from each element of the array AR); %ABS =
      * absolute value; %CHAR = number as text; %LEN = its digits;
      * MONITOR ... ON-ERROR ... ENDMON = try ... catch; DSPLY =
      * displayed output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, VALUE = a parameter passed by
      * value, RETURN = its value, CALLP = call of a procedure).
     DPA               S              7  2 DIM(3) INZ(-12.34)
     DIA               S              3  0 DIM(3) INZ(-7)
     DAR               S              7  2 DIM(3) INZ(10)
     DX                S              5  2 INZ(-1.25)
     DDB               S             18  0 INZ(-123456789012345678)
     DI                S              5  0 INZ(2)
     DK                S              5  0
     DL                S              5  0
     DN                S              9  3
     DY                S              7  2
     DR                S            100    VARYING
     DABSP             PR             9  3
     DpV                              5  2 VALUE
     DQ                PR             9  3
     DRP               PR
      * In a loop, with negative elements that change at each turn
     C     1             DO        3             K
     C                   EVAL      PA(K) = PA(K) + K
     C                   EVAL      R = %CHAR(%ABS(X))
     C                   EVAL      R = R + ' ' + %CHAR(%ABS(IA(K)))
     C                   EVAL      R = R + ' ' + %CHAR(%ABS(PA(K)) + X)
     C                   EVAL      R = R + ' ' + %CHAR(%ABS(IA(K)) * X)
     C                   EVAL      L = %LEN(%ABS(PA(K)) + X)
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      N = %ABS(PA(K)) / 4 + X
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL(H)   Y = %ABS(PA(K)) / 3 - %ABS(IA(K))
     C                   EVAL      R = R + ' ' + %CHAR(Y)
     C     R             DSPLY
     C                   ENDDO
      * 18 digits: exact (#956)
     C                   EVAL      R = %CHAR(%ABS(DB) + 1)
     C     R             DSPLY
      * Each element of AR minus 9.34 (the absolute value of PA(3))
     C                   EVAL      AR -= %ABS(PA(K - 1))
     C                   EVAL      R = %CHAR(AR(1)) + ' ' + %CHAR(AR(3))
     C     R             DSPLY
      * An element out of the array inside %ABS: 'ERR'
     C                   EVAL      K = 4
     C                   MONITOR
     C                   EVAL      N = %ABS(PA(K)) / 4 + X
     C     N             DSPLY
     C                   ON-ERROR
     C     'ERR'         DSPLY
     C                   ENDMON
      * ABSP from the program, from Q and from RP: the same value
      * (into Y, of 2 decimals, 1.33, then into N, 1.335)
     C                   EVAL      Y = ABSP(0)
     C                   EVAL      R = %CHAR(Y)
     C                   EVAL      N = Q()
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL      N = 0
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * ABSP: %ABS of PA(I) of the program (I is 2: 10.34) divided by
      * 4, plus X of the program, into N of the program
     PABSP             B
     DABSP             PI             9  3
     DpV                              5  2 VALUE
     C                   EVAL      N = %ABS(PA(I)) / 4 + X
     C                   RETURN    N
     PABSP             E
      * Q: locals I (out of the array) and X, then ABSP in an
      * expression
     PQ                B
     DQ                PI             9  3
     DI                S              5  0 INZ(9)
     DX                S              5  2 INZ(100)
     DM                S              9  3
     C                   EVAL      M = ABSP(X)
     C                   RETURN    M
     PQ                E
      * RP: locals I and X, then ABSP by CALLP (ABSP sets N of the
      * program)
     PRP               B
     DRP               PI
     DI                S              5  0 INZ(9)
     DX                S              5  2 INZ(100)
     C                   CALLP     ABSP(X)
     PRP               E
