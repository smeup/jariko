      * Integer (I) and unsigned (U) fields hold their byte range only,
      * and a value that does not fit raises status 00103 (issue #913);
      * integer arithmetic beyond a long gives a decimal, which a field of
      * 30 digits holds (issue #878). Natively, as on the old runtime.
      * Run by NativeRuntimeTest, which expects for K = 1, then K = 2:
      * YYYYYYNYY and 25000000000000000000 9223372036854775807 0, then
      * NNNNNNYNN and 50000000000000000000 9223372036854775807 0
      * (Y: the value fits, N: status 00103). RPG notes: fixed format,
      * D = declarations (3I 0: integer of 1 byte, -128..127; 3U 0:
      * unsigned of 1 byte, 0..255; 5I: 2 bytes; 10I: 4 bytes; 20I and
      * 20U: 8 bytes; 30P 0: packed of 30 digits), C = code. MONITOR ...
      * ON-ERROR 00103 ... ENDMON = try/catch of that status; EVAL =
      * assignment; EXSR/BEGSR = subroutine; %CHAR = number as text;
      * FOR = loop; DSPLY = the output; SETON LR = end of program.
     DI3               S              3I 0
     DU3               S              3U 0
     DI5               S              5I 0
     DI10              S             10I 0
     DI20              S             20I 0
     DU20              S             20U 0
     DP                S             30P 0
     DA                S             15  0 INZ(5000000000)
     DK                S              3  0
     DC                S              1
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
     C                   EVAL      R = ''
     C                   MONITOR
     C                   EVAL      I3 = 126 + K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      I3 = -127 - K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      U3 = 254 + K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      U3 = 1 - K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      I5 = 32766 + K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      I10 = 2147483646 + K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      U20 = K - 2
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C                   MONITOR
     C                   EVAL      I20 = 9223372036854775806 + K
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
      * X = X + 1 from 126 (K = 1) or 127 (K = 2)
     C                   EVAL      I3 = 125 + K
     C                   MONITOR
     C                   EVAL      I3 = I3 + 1
     C                   EVAL      C = 'Y'
     C                   ON-ERROR  00103
     C                   EVAL      C = 'N'
     C                   ENDMON
     C                   EXSR      ADDC
     C     R             DSPLY
      * a product beyond a long, into 30 digits: a decimal that fits
     C                   EVAL      P = A * A * K
     C                   EVAL      R = %CHAR(P) + ' ' + %CHAR(I20) + ' ' +
     C                             %CHAR(U20)
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * ADDC: adds C (Y or N) to R
     C     ADDC          BEGSR
     C                   EVAL      R = R + C
     C                   ENDSR
