      * ADD, SUB, Z-ADD and Z-SUB of a result with more integer digits
      * than the target drop the high-order digits, as on IBM i (issue
      * #883), in variables, in a field of a data structure, in a binary
      * field and in one of 25 digits (23 before the decimal point, built
      * from a product beyond a long, cut only when K = 2); an integer (I)
      * field refuses the result with status 00103 instead, as EVAL does.
      * Run by NativeRuntimeTest, which expects, for K = 1 then K = 2:
      * .99 .99 -.99 9991 Y 99999999999999999999999.99 -991.00
      * 1.99 1.99 -1.99 9992 N .99 -992.00
      * RPG notes: fixed format, D = declarations (5S 2: zoned, 5 digits,
      * 2 decimals; P: packed; 4B: binary; 5I: integer of 2 bytes; DS1 a
      * data structure), C = code. Z-ADD X Y: Y = X; ADD X Y: Y = Y + X;
      * SUB X Y: Y = Y - X; Z-SUB X Y: Y = -X. MONITOR ... ON-ERROR 00103
      * ... ENDMON = try/catch of that status; EVAL = assignment; %CHAR =
      * number as text; FOR = loop; DSPLY = the output; SETON LR = end.
     DDS1              DS
     D FZ                             5S 2
     DV                S              5S 2
     DV2               S              5S 2
     DP                S              5P 2
     DB                S              4B 0
     DI                S              5I 0
     DG                S             25  2
     DX                S             15  2 INZ(9999999999999.99)
     DN                S              6  0
     DK                S              3  0
     DC                S              1
     DR                S             80
     C                   FOR       K = 1 TO 2
     C                   Z-ADD     999.99        V
     C                   ADD       K             V
     C                   Z-ADD     999.99        FZ
     C                   ADD       K             FZ
     C                   Z-ADD     -999.99       P
     C                   SUB       K             P
     C                   EVAL      N = 99990 + K
     C                   Z-ADD     N             B
     C                   Z-SUB     N             V2
     C                   EVAL      G = X * 10000000000
     C                   EVAL      G = G + 99999999.99
     C                   EVAL      N = K - 1
     C                   ADD       N             G
     C                   MONITOR
     C                   Z-ADD     32766         I
     C                   ADD       K             I
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EVAL      R = %CHAR(V) + ' ' + %CHAR(FZ) + ' ' +
     C                             %CHAR(P) + ' ' + %CHAR(B) + ' ' + C +
     C                             ' ' + %CHAR(G) + ' ' + %CHAR(V2)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
