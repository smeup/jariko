      * Procedures whose data have the same names: OUTER and INNER both
      * have a parameter pMin and a local X, of different types, and the
      * program has a variable X too. Each must keep its own value when
      * OUTER calls INNER, both running natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations (n 0 = n digits, no decimals; PR =
      * prototype of a procedure, PI = its interface, VALUE = parameter
      * passed by value), C = code, P ... B / P ... E = start and end of
      * a procedure. EVAL = assignment, FOR = loop, RETURN = the value of
      * the procedure, DSPLY = displayed output (what the test checks),
      * SETON LR = end.
     D X               S             10I 0 INZ(7)
     D I               S             10I 0
     D T               S             15P 5
     D W               S             40
     DOUTER            PR            15P 5
     D pMin                          15P 5 VALUE
     DINNER            PR            10I 0
     D pMin                          10I 0 VALUE
      * OUTER(I) = INNER(I) + I + 2 * I = (10 * I + I) + 3 * I = 14 * I:
      * I = 1..3 gives 14 + 28 + 42 = 84; the X of the program stays 7
     C                   FOR       I = 1 TO 3
     C                   EVAL      T = T + OUTER(I)
     C                   ENDFOR
     C                   EVAL      W = %CHAR(T) + ' ' + %CHAR(X)
     C     W             DSPLY
     C                   SETON                                        LR
      * Its X is twice pMin, set before INNER runs and read after it
     POUTER            B
     DOUTER            PI            15P 5
     D pMin                          15P 5 VALUE
     D X               S             15P 5
     C                   EVAL      X = pMin * 2
     C                   RETURN    INNER(pMin) + pMin + X
     POUTER            E
      * Its X is ten times pMin; it returns X + pMin
     PINNER            B
     DINNER            PI            10I 0
     D pMin                          10I 0 VALUE
     D X               S             10I 0
     C                   EVAL      X = pMin * 10
     C                   RETURN    X + pMin
     PINNER            E
