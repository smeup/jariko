      * Numeric array elements and array fields of a data structure,
      * natively. Run by NativeRuntimeTest, with the native runtime off and
      * on: the output must be the same. RPG notes: fixed format, D =
      * declarations: A and P are arrays (DIM = number of elements; P of
      * decimals); DS = data structure, with the arrays FS (strings), FZ
      * (zoned) and FP (packed) as fields, one after the other. C = code.
      * EVAL = assignment; X(I) = element I of the array X; %CHAR = a
      * number as a string; + of strings joins them; IF = condition; FOR =
      * loop; EXSR/BEGSR = subroutine call; DSPLY = displayed output (what
      * the test checks); SETON LR = end of program.
     DA                S              5  0 DIM(4)
     DP                S              7  2 DIM(3)
     DDS1              DS
     D FS                             3    DIM(2)
     D FZ                             4S 0 DIM(3)
     D FP                             6P 2 DIM(2)
     DI                S              3  0
     DK                S              3  0
     DN                S              9  2
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * Standalone arrays: elements read in sums (94.25 on the first pass)
      * and a condition (GT)
     C                   FOR       I = 1 TO 4
     C                   EVAL      A(I) = I * 10 + K
     C                   ENDFOR
     C                   EVAL      P(2) = 1.25
     C                   EVAL      N = A(1) + A(4) * 2 + P(2)
     C                   EXSR      SHOWN
     C                   EVAL      I = 3
     C                   EVAL      R = 'LE'
     C                   IF        A(I) > 30
     C                   EVAL      R = 'GT'
     C                   ENDIF
     C     R             DSPLY
      * Array fields of the data structure: written, then read back (41.00
      * and [   ][XY ] on the first pass)
     C                   EVAL      FS(2) = 'XY'
     C                   EVAL      FZ(3) = 25 + K
     C                   EVAL      FP(1) = 7.5
     C                   EVAL      N = FZ(3) + FP(1) * 2
     C                   EXSR      SHOWN
     C                   EVAL      R = '[' + FS(1) + '][' + FS(2) + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * SHOWN: displays N
     C     SHOWN         BEGSR
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
     C                   ENDSR
