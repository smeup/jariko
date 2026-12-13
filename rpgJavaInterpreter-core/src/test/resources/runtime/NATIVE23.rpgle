      * EVAL of elements of numeric arrays, in loops that run natively:
      * a decimal array of 21 digits as VALORE of performance/PERFPROC01
      * (values truncated to its 6 decimals), an integer array, the result
      * of a procedure times a decimal. Run by NativeRuntimeTest, with
      * the native runtime off and on: the output must be the same
      * (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 21 6 =
      * 21 digits with 6 decimals, DIM(5) = array of 5 elements; PR =
      * prototype of a procedure, PI = its interface, VALUE = parameter
      * passed by value), C = code, P ... B / P ... E = start and end of
      * a procedure. EVAL = assignment, FOR = loop, RETURN = the value of
      * the procedure, DSPLY = displayed output (what the test checks),
      * SETON LR = end.
     D VAL             S             21  6 DIM(5)
     D INT             S             10I 0 DIM(5)
     D I               S             10I 0
     D T               S             21  6
     D W               S             60
     DTWICE            PR            10I 0
     D pN                            10I 0 VALUE
      * VAL(I) = 1.2345678 * I, each cut to 6 decimals: 1.234567,
      * 2.469135, 3.703703, 4.938271, 6.172839, whose sum is 18.518515
     C                   FOR       I = 1 TO 5
     C                   EVAL      VAL(I) = 1.2345678 * I
     C                   ENDFOR
     C                   EVAL      T = VAL(1) + VAL(2) + VAL(3) + VAL(4)
     C                                 + VAL(5)
     C                   EVAL      W = %CHAR(T)
     C     W             DSPLY
      * INT(I) = TWICE(I) * 3.5, cut to an integer: 7 14 21 28 35
     C                   FOR       I = 1 TO 5
     C                   EVAL      INT(I) = TWICE(I) * 3.5
     C                   ENDFOR
     C                   EVAL      W = %CHAR(INT(1)) + ' ' + %CHAR(INT(2)) + ' '
     C                                 + %CHAR(INT(3)) + ' ' + %CHAR(INT(4))
     C                                 + ' ' + %CHAR(INT(5))
     C     W             DSPLY
      * A value whose 6 decimals make it too long for a long:
      * 123456789012345.5
     C                   EVAL      VAL(5) = 1234567890123.45 * 100 + 0.5
     C                   EVAL      W = %CHAR(VAL(5))
     C     W             DSPLY
     C                   SETON                                        LR
      * pN * 2
     PTWICE            B
     DTWICE            PI            10I 0
     D pN                            10I 0 VALUE
     C                   RETURN    pN * 2
     PTWICE            E
