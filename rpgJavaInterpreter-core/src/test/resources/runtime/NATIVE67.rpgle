      * ADD, SUB, Z-ADD and Z-SUB into fields of a data structure, natively.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same. RPG notes: fixed format, D = declarations;
      * DS = data structure, with the numeric fields FZ (zoned, 2 decimals),
      * FP (packed, 2 decimals), FI (integer) and FB (binary). C = code.
      * Z-ADD F2 R: R = F2; Z-SUB F2 R: R = -F2; ADD F2 R: R = R + F2;
      * F1 ADD F2 R: R = F1 + F2 (SUB the same with -). %CHAR = a number
      * as a string; + of strings joins them; FOR = loop; EXSR/BEGSR =
      * subroutine call; DSPLY = displayed output (what the test checks);
      * SETON LR = end of program.
     DDS1              DS
     D FZ                             5S 2
     D FP                             7P 2
     D FI                            10I 0
     D FB                             9B 0
     DK                S              3  0
     DN                S              5  1 INZ(2.5)
     DR                S             80    VARYING
     C                   FOR       K = 1 TO 2
      * Set and changed: FZ 7, then 9.50; FP = FZ - 1.25; FI = -K; FB
     C                   Z-ADD     7             FZ
     C                   ADD       N             FZ
     C     FZ            SUB       1.25          FP
     C                   Z-SUB     K             FI
     C     FI            ADD       100           FB
     C                   EXSR      SHOW
      * Fields as operands (FI = 107.25 cut to 107), FZ added to itself
      * (a result too large for its field: see NATIVE68)
     C     FP            ADD       FB            FI
     C                   ADD       FZ            FZ
     C                   SUB       FI            FP
     C                   EXSR      SHOW
     C                   ENDFOR
     C                   SETON                                        LR
      * SHOW: displays the four fields
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(FZ) + ' ' + %CHAR(FP)
     C                   EVAL      R = R + ' ' + %CHAR(FI) + ' ' + %CHAR(FB)
     C     R             DSPLY
     C                   ENDSR
