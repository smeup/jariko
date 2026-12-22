      * NATIVE250: %LEN of a numeric array element or of a numeric
      * expression, run by NativeRuntimeTest.lenOfNumericExpressions,
      * which expects the same output on both runtimes. %LEN of such
      * a value is the number of digits of its result (issue #926): an
      * element has the digits of the array, a sum one integer digit
      * more than its larger operand, a product the digits of both
      * operands. The value is still computed, so an index out of the
      * array fails (MONITOR shows 'ERR').
      * LENP, a procedure, reads the array PA and the index I of the program; Q
      * and R call it with locals named I (out of the array): LENP must read the
      * I of the program. Q calls it in an expression, R by CALLP (R is native;
      * the test also keeps CALLP in procedures on the old runtime).
      *
      * RPG notes: fixed format, D = declarations (DS = data structure;
      * DIM(n) = array of n elements; 7 2 = a number of 7 digits, 2 of
      * them decimals; INZ = initial value), C = code. DO n K ... ENDDO
      * = loop with K from 1 to n; EVAL = assignment; %CHAR = number as
      * text; MONITOR ... ON-ERROR ... ENDMON = try ... catch; DSPLY =
      * displayed output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, VALUE = a parameter passed by
      * value, RETURN = its value, CALLP = call of a procedure).
     D DS1             DS
     D  FA                            4  1 DIM(2) INZ(-3.5)
     DPA               S              7  2 DIM(3) INZ(-12.34)
     DIA               S              3  0 DIM(3) INZ(7)
     DX                S              5  2 INZ(1.25)
     DI                S              5  0 INZ(2)
     DK                S              5  0
     DL                S              5  0
     DJ                S              5  0
     DR                S            100    VARYING
     DLENP             PR             5  0
     DpV                              5  2 VALUE
     DQ                PR             5  0
     DRP               PR
      * Elements and expressions, in a loop: the digits do not depend
      * on the values (negative and with decimals here)
     C     1             DO        3             K
     C                   EVAL      L = %LEN(PA(K))
     C                   EVAL      R = %CHAR(L)
     C                   EVAL      L = %LEN(IA(K))
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(PA(K) * X)
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(PA(K) + X)
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(-PA(K) - 1.5)
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(IA(K) + IA(I) * 10)
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(FA(I - 1))
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C                   EVAL      L = %LEN(PA(I) - X) + K
     C                   EVAL      R = R + ' ' + %CHAR(L)
     C     R             DSPLY
     C                   ENDDO
      * An element out of the array: the value fails, 'ERR'
     C                   EVAL      K = 4
     C                   MONITOR
     C                   EVAL      L = %LEN(PA(K))
     C     L             DSPLY
     C                   ON-ERROR
     C     'ERR'         DSPLY
     C                   ENDMON
      * The element out of the array inside a sum: 'ERR' too
     C                   MONITOR
     C                   EVAL      L = %LEN(X + IA(K - 4))
     C     L             DSPLY
     C                   ON-ERROR
     C     'ERR'         DSPLY
     C                   ENDMON
      * LENP from the program, from Q and from R: 8 each time
     C                   EVAL      L = LENP(X)
     C     L             DSPLY
     C                   EVAL      L = Q()
     C     L             DSPLY
     C                   EVAL      L = 0
     C                   CALLP     RP()
     C     L             DSPLY
     C                   SETON                                        LR
      * LENP: %LEN of a sum of an element of PA (at the I of the
      * program, 2) and pV: 6 integer digits and 2 decimals, 8
     PLENP             B
     DLENP             PI             5  0
     DpV                              5  2 VALUE
     C                   EVAL      L = %LEN(PA(I) + pV)
     C                   RETURN    L
     PLENP             E
      * Q: a local I out of the array, then LENP in an expression
     PQ                B
     DQ                PI             5  0
     DI                S              5  0 INZ(9)
     C                   EVAL      J = LENP(I)
     C                   RETURN    J
     PQ                E
      * RP: a local I out of the array, then LENP by CALLP (LENP sets
      * L of the program)
     PRP               B
     DRP               PI
     DI                S              5  0 INZ(9)
     C                   CALLP     LENP(I)
     PRP               E
