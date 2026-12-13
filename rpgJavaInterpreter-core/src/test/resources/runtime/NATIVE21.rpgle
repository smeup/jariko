      * A procedure like P_RND of performance/PERFPROC01, run natively:
      * %SUBST of a string of the program, %INT of a string, %REM, and a
      * counter of the program changed at every call; the program picks
      * elements of a compile-time array with the result, and %ELEM.
      * Also %INT of strings with a sign or decimals, and of decimals.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 10I 0 =
      * integer, 10U 0 = unsigned, 15P 0 = packed, DIM(4) CTDATA = array
      * of 4 elements whose values are the lines after ** LET at the end;
      * PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value), C = code, P ... B / P ... E = start
      * and end of a procedure. EVAL = assignment, FOR = loop, MULT/ADD =
      * multiply/add into the result field, %REM = remainder, DSPLY =
      * displayed output (what the test checks), SETON LR = end.
     D Counter         S             10U 0 INZ(1)
     D Stamp           S             26A   INZ('2024-01-15-10.20.30.123456')
     D LET             S              1    DIM(4) CTDATA PERRCD(1)
     D I               S             10I 0
     D W               S             40
     D X               S             10I 0
     D D               S              7P 2
     D S               S             10
     DPICK             PR            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
      * Ten picks among the 4 letters: the letters depend on the counter
      * and on the stamp, as in PERFPROC01: ADCBADCBAD
     C                   EVAL      W = ''
     C                   FOR       I = 1 TO 10
     C                   EVAL      W = %TRIM(W) + LET(PICK(1 : %ELEM(LET)))
     C                   ENDFOR
     C     W             DSPLY
      * The counter after 10 calls: 11
     C                   EVAL      W = %CHAR(Counter)
     C     W             DSPLY
      * %INT of strings: '  42 ' = 42, '12-' = -12, '3.7' = 3, '9,9' = 9
     C                   EVAL      S = '  42 '
     C                   EVAL      X = %INT(S)
     C                   EVAL      W = %CHAR(X)
     C                   EVAL      S = '12-'
     C                   EVAL      X = %INT(S)
     C                   EVAL      W = %TRIM(W) + ' ' + %CHAR(X)
     C                   EVAL      S = '3.7'
     C                   EVAL      X = %INT(S)
     C                   EVAL      W = %TRIM(W) + ' ' + %CHAR(X)
     C                   EVAL      S = '9,9'
     C                   EVAL      X = %INT(S)
     C                   EVAL      W = %TRIM(W) + ' ' + %CHAR(X)
     C     W             DSPLY
      * %INT of decimals, truncated toward zero: 7.99 = 7, -7.99 = -7
     C                   EVAL      D = 7.99
     C                   EVAL      X = %INT(D)
     C                   EVAL      W = %CHAR(X)
     C                   EVAL      D = -7.99
     C                   EVAL      X = %INT(D)
     C                   EVAL      W = %TRIM(W) + ' ' + %CHAR(X)
     C     W             DSPLY
     C                   SETON                                        LR
      * A number from pMin to pMax, from the stamp and the counter
     PPICK             B
     DPICK             PI            10I 0
     D pMin                          10I 0 VALUE
     D pMax                          10I 0 VALUE
     D Seed            S             10U 0
     D Part            S              8A
     D Combined        S             15P 0
     D Range           S              5P 0
     D Modulus         S             10U 0 INZ(2147483647)
     C                   EVAL      Part = %SUBST(Stamp : 18 : 8)
     C                   EVAL      Combined = %INT(Part)
     C                   MULT      10000         Combined
     C                   ADD       Counter       Combined
     C                   ADD       1             Counter
     C                   EVAL      Seed = %REM(Combined * 7919 : Modulus)
     C                   EVAL      Range = pMax - pMin + 1
     C                   RETURN    pMin + %REM(Seed : Range)
     PPICK             E
** LET
A
B
C
D
