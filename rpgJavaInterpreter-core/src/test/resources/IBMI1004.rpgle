      * IBMI1004: a division by zero in DIV, %DIV and %REM is status
      * 00102, as in EVAL, and leaves the result fields and indicators
      * unchanged (jariko issue 1004). DIV by *ZEROS does not compile.
      * Run by Ibmi1004Test.divisionByZeroIsStatus102.
      *
      * RPG notes: fixed format; D = declarations (S = standalone field:
      * length, type S zoned, I integer, B binary, P or blank packed,
      * decimals; DIM = array); C = code. MONITOR / ON-ERROR 00102 = try,
      * catch of that status; the second ON-ERROR catches any other.
      * DIV: factor 1 / factor 2 = result, MVR = remainder of the DIV
      * before it; (H) = half adjust; 61 62 63 = resulting indicators.
      * DSPLY = the output the test asserts on; SETON LR = end. Each case
      * shows 102 and then the fields, which keep their values.
     D A               S              5P 0
     D B               S              5P 0
     D C               S              5P 0
     D R               S              5P 0
     D AZ              S              5S 2
     D BZ              S              5S 2
     D CZ              S              5S 2
     D AI              S             10I 0
     D BI              S             10I 0
     D CI              S             10I 0
     D AB              S              9B 0
     D BB              S              9B 0
     D CB              S              9B 0
     D ARA             S              5P 0 DIM(3)
     D ARB             S              5P 0 DIM(3)
     D ARC             S              5P 0 DIM(3)
     D M               S             52
     D S               S             30
      * K01 DIV packed by zero
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C     A             DIV       B             C
     C                   EVAL      M = 'K01 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K01 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K01 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K02 DIV without factor 1
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   DIV       B             C
     C                   EVAL      M = 'K02 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K02 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K02 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K03 DIV(H) by zero
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C     A             DIV(H)    B             C
     C                   EVAL      M = 'K03 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K03 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K03 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K04 DIV zero by zero
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C     B             DIV       B             C
     C                   EVAL      M = 'K04 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K04 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K04 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K05 DIV with resulting indicators 61 62 63
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C     A             DIV       B             C                    616263
     C                   EVAL      M = 'K05 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K05 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K05 <other '
     C                   ENDMON
     C                   EVAL      S = *IN61 + *IN62 + *IN63 + ' ' + %CHAR(C)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K06 DIV and MVR
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C     A             DIV       B             C
     C                   MVR                     R
     C                   EVAL      M = 'K06 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K06 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K06 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K07 DIV zoned with decimals
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   EVAL      AZ = 1.5
     C                   EVAL      BZ = 0
     C                   EVAL      CZ = 7
     C                   SETOFF                                       616263
     C                   MONITOR
     C     AZ            DIV       BZ            CZ
     C                   EVAL      M = 'K07 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K07 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K07 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(CZ)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K08 DIV integer
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   EVAL      AI = 10
     C                   EVAL      BI = 0
     C                   EVAL      CI = 7
     C                   SETOFF                                       616263
     C                   MONITOR
     C     AI            DIV       BI            CI
     C                   EVAL      M = 'K08 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K08 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K08 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(CI)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K09 DIV binary
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   EVAL      AB = 10
     C                   EVAL      BB = 0
     C                   EVAL      CB = 7
     C                   SETOFF                                       616263
     C                   MONITOR
     C     AB            DIV       BB            CB
     C                   EVAL      M = 'K09 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K09 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K09 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(CB)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K10 EVAL /
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL      C = A / B
     C                   EVAL      M = 'K10 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K10 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K10 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K11 EVAL(H) /
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL(H)   C = A / B
     C                   EVAL      M = 'K11 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K11 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K11 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K12 EVAL %DIV
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL      C = %DIV(A:B)
     C                   EVAL      M = 'K12 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K12 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K12 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K13 EVAL %REM
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL      C = %REM(A:B)
     C                   EVAL      M = 'K13 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K13 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K13 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K14 EVAL %DIV integer
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   EVAL      AI = 10
     C                   EVAL      BI = 0
     C                   EVAL      CI = 7
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL      CI = %DIV(AI:BI)
     C                   EVAL      M = 'K14 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K14 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K14 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(CI)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K15 EVAL %REM integer
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   EVAL      AI = 10
     C                   EVAL      BI = 0
     C                   EVAL      CI = 7
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   EVAL      CI = %REM(AI:BI)
     C                   EVAL      M = 'K15 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K15 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K15 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(CI)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K16 IF with %DIV
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   IF        %DIV(A:B) > 0
     C                   EVAL      C = 1
     C                   ENDIF
     C                   EVAL      M = 'K16 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K16 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K16 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
      * K17 IF with %REM
     C                   EVAL      A = 10
     C                   EVAL      B = 0
     C                   EVAL      C = 7
     C                   EVAL      R = 8
     C                   SETOFF                                       616263
     C                   MONITOR
     C                   IF        %REM(A:B) = 0
     C                   EVAL      C = 1
     C                   ENDIF
     C                   EVAL      M = 'K17 <ok '
     C                   ON-ERROR  00102
     C                   EVAL      M = 'K17 <102 '
     C                   ON-ERROR
     C                   EVAL      M = 'K17 <other '
     C                   ENDMON
     C                   EVAL      S = %CHAR(C) + ' ' + %CHAR(R)
     C                   EVAL      M = %TRIMR(M) + ' ' + %TRIMR(S) + '>'
     C     M             DSPLY
     C                   SETON                                        LR
