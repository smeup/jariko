      * EVAL with +=, -= and *= into fields of a data structure, natively.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same. RPG notes: fixed format, D = declarations;
      * DS = data structure, with the numeric fields FZ (zoned, 2
      * decimals), FP (packed, 3 decimals) and FI (integer). C = code. EVAL
      * F += X is F = F + X (-= and *= the same); %CHAR = a number as a
      * string; + of strings joins them; FOR = loop; DSPLY = displayed
      * output (what the test checks); SETON LR = end of program.
     DDS1              DS
     D FZ                             7S 2
     D FP                             9P 3
     D FI                            10I 0
     DK                S              3  0
     DN                S              5  2 INZ(1.25)
     DR                S             80    VARYING
     C                   EVAL      FZ = 10
     C                   EVAL      FP = 2
     C                   EVAL      FI = 100
      * Three passes: FZ grows by 1 and by N, FP is multiplied by 1.5,
      * FI decreases by K * 3 and doubles
     C                   FOR       K = 1 TO 3
     C                   EVAL      FZ += 1
     C                   EVAL      FZ += N
     C                   EVAL      FP *= 1.5
     C                   EVAL      FI -= K * 3
     C                   EVAL      FI *= 2
     C                   EVAL      FZ = FZ + 1
     C                   EVAL      R = %CHAR(FZ) + ' ' + %CHAR(FP)
     C                   EVAL      R = R + ' ' + %CHAR(FI)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
