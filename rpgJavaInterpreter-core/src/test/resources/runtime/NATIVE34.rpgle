      * Procedure calls in the conditions of DOW, DOU, IF/ELSEIF and WHEN,
      * and in the end value of FOR, all run natively. A condition calls
      * its procedures every time it is tested, so each procedure counts
      * its calls in G: the test checks the results and the number of
      * calls. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (10I 0 = integer; PR =
      * prototype of a procedure, PI = its interface, VALUE = parameter
      * passed by value), C = code, P ... B / P ... E = start and end of a
      * procedure. EVAL = assignment, DOW = loop while true (tested before
      * each pass), DOU = loop until true (tested after each pass), FOR =
      * counted loop (its end value is computed before each pass),
      * IF/ELSEIF/ELSE, SELECT/WHEN = switch, %CHAR = number as text,
      * DSPLY = displayed output (what the test checks), SETON LR = end.
     DG                S             10I 0
     DN                S             10I 0
     DK                S             10I 0
     DI                S             10I 0
     DT                S             10I 0
     DR                S             30
     DTWICE            PR            10I 0
     D pN                            10I 0 VALUE
     DLIM              PR            10I 0
      * TWICE(0) to TWICE(5) tested: 6 calls, N stops at 5: 5 6
     C                   DOW       TWICE(N) < 10
     C                   EVAL      N = N + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(G)
     C     R             DSPLY
      * LIM gives 3, computed 4 times (3 passes and the last test):
      * T = 1 + 2 + 3: 6 10
     C                   FOR       I = 1 TO LIM()
     C                   EVAL      T = T + I
     C                   ENDFOR
     C                   EVAL      R = %CHAR(T) + ' ' + %CHAR(G)
     C     R             DSPLY
      * Tested after K = 1, 2 and 3: 3 calls: 3 13
     C                   DOU       TWICE(K) >= 6
     C                   EVAL      K = K + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(K) + ' ' + %CHAR(G)
     C     R             DSPLY
      * The IF is false, the ELSEIF calls once and is true: ELSEIF 14
     C                   IF        K = 0
     C                   EVAL      R = 'IF'
     C                   ELSEIF    TWICE(K) = 6
     C                   EVAL      R = 'ELSEIF'
     C                   ELSE
     C                   EVAL      R = 'ELSE'
     C                   ENDIF
     C                   EVAL      R = %TRIM(R) + ' ' + %CHAR(G)
     C     R             DSPLY
      * The first WHEN calls and is false, the second calls and is true;
      * the third is not tested: WHEN 16
     C                   SELECT
     C                   WHEN      TWICE(K) = 0
     C                   EVAL      R = 'FIRST'
     C                   WHEN      TWICE(K) = 6
     C                   EVAL      R = 'WHEN'
     C                   WHEN      TWICE(K) = 6
     C                   EVAL      R = 'THIRD'
     C                   ENDSL
     C                   EVAL      R = %TRIM(R) + ' ' + %CHAR(G)
     C     R             DSPLY
     C                   SETON                                        LR
      * Twice its parameter; counts the call in G
     PTWICE            B
     DTWICE            PI            10I 0
     D pN                            10I 0 VALUE
     C                   EVAL      G = G + 1
     C                   RETURN    pN * 2
     PTWICE            E
      * Always 3; counts the call in G
     PLIM              B
     DLIM              PI            10I 0
     C                   EVAL      G = G + 1
     C                   RETURN    3
     PLIM              E
