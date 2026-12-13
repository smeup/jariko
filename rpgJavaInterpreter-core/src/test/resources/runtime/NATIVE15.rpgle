      * Procedure calls in statements the native runtime leaves to the old
      * one: only the variables that the called procedures (and the ones
      * they call) name are copied between the two runtimes, so a
      * procedure that changes a variable of the program must be seen.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 10I 0 =
      * integer; PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value), C = code, P ... B / P ... E = start and
      * end of a procedure. EVAL = assignment, FOR = loop, RETURN = the
      * value of the procedure, DSPLY = displayed output (what the test
      * checks), SETON LR = end.
     D N               S             10I 0
     D M               S             10I 0
     D R               S             10I 0
     D T               S             10I 0
     D I               S             10I 0
     D W               S             40
     DINCN             PR            10I 0
     DOUTER            PR            10I 0
     D pV                            10I 0 VALUE
     DINNER            PR            10I 0
     D pV                            10I 0 VALUE
      * INCN adds 1 to N and returns N * 2; called 3 times from N = 0: N is
      * 3, the last result 6, their sum 2 + 4 + 6 = 12
     C                   EVAL      N = 0
     C                   EVAL      T = 0
     C                   FOR       I = 1 TO 3
     C                   EVAL      R = INCN()
     C                   EVAL      T = T + R
     C                   ENDFOR
     C                   EVAL      W = %CHAR(N) + ' ' + %CHAR(R) + ' '
     C                             + %CHAR(T)
     C     W             DSPLY
      * OUTER calls INNER, which adds its parameter to M; from M = 10,
      * OUTER(5) adds 5 twice and returns M: 20, and M is 20
     C                   EVAL      M = 10
     C                   EVAL      R = OUTER(5)
     C                   EVAL      W = %CHAR(R) + ' ' + %CHAR(M)
     C     W             DSPLY
      * The caller changes N and M between calls: INCN from 100 makes N
      * 101 and gives 202, OUTER(1) from M = 0 gives 2: 101 2 204
     C                   EVAL      N = 100
     C                   EVAL      M = 0
     C                   EVAL      R = INCN() + OUTER(1)
     C                   EVAL      W = %CHAR(N) + ' ' + %CHAR(M) + ' '
     C                             + %CHAR(R)
     C     W             DSPLY
     C                   SETON                                        LR
      * Adds 1 to N, returns N * 2
     PINCN             B
     DINCN             PI            10I 0
     C                   EVAL      N = N + 1
     C                   RETURN    N * 2
     PINCN             E
      * Adds pV to M twice, through INNER, returns M
     POUTER            B
     DOUTER            PI            10I 0
     D pV                            10I 0 VALUE
     D X               S             10I 0
     C                   EVAL      X = INNER(pV)
     C                   EVAL      X = INNER(pV)
     C                   RETURN    M
     POUTER            E
      * Adds pV to M, returns M
     PINNER            B
     DINNER            PI            10I 0
     D pV                            10I 0 VALUE
     C                   EVAL      M = M + pV
     C                   RETURN    M
     PINNER            E
