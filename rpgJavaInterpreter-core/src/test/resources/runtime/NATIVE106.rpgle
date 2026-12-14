      * Comparisons of an integer with a decimal number, natively, as the
      * old runtime makes them: =, <> and >= compare them by their integer
      * part, so that 2 = 2.50 holds (issue #895; IBM i compares by
      * value), while <, <= and > compare by value. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (I:
      * integer; P: number with 2 decimals; K: number; R: varying string),
      * C = code. IF = condition, IFEQ = the same in the fixed form (factor
      * 1 EQ factor 2); + of strings joins them; EVAL = assignment; DO =
      * counted loop; DSPLY = displayed output (what the test checks);
      * SETON LR = end of program.
     DI                S              3  0
     DP                S              5  2
     DK                S              3  0
     DR                S             50    VARYING
      * Twice: I = 2 and P = 2.50, then I = -1 and P = -0.58 (I + 1 = P
      * holds: 0 and -0.58 have the integer part 0)
     C     1             DO        2             K
     C                   EVAL      I = 7 * K - 5 - (K - 1) * 10
     C                   EVAL      P = I + 0.5 - (K - 1) * 0.08
     C                   EVAL      R = ''
     C                   IF        I = P
     C                   EVAL      R = R + '=;'
     C                   ENDIF
     C                   IF        I <> P
     C                   EVAL      R = R + '<>;'
     C                   ENDIF
     C                   IF        I < P
     C                   EVAL      R = R + '<;'
     C                   ENDIF
     C                   IF        I <= P
     C                   EVAL      R = R + '<=;'
     C                   ENDIF
     C                   IF        I > P
     C                   EVAL      R = R + '>;'
     C                   ENDIF
     C                   IF        I >= P
     C                   EVAL      R = R + '>=;'
     C                   ENDIF
     C                   IF        P >= I
     C                   EVAL      R = R + 'P>=I;'
     C                   ENDIF
     C     I             IFEQ      P
     C                   EVAL      R = R + 'IFEQ;'
     C                   ENDIF
     C                   IF        I + 1 = P
     C                   EVAL      R = R + 'I+1=P'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
