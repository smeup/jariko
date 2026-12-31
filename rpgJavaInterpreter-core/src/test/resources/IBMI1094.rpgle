      * IBMI1094: CHECK and CHECKR: default start, start in and out of
      * the field, kinds of base string, result and indicator together,
      * array result (jariko issues 1094 and 1095).
      * Run by Ibmi1094Test.checkAndCheckr. A line shows the result and
      * indicator 60, then "found" when %FOUND; <100> = status 00100.
      *
      * RPG notes: fixed format; D = declarations (S = standalone field,
      * DS = data structure, DIM = array, VARYING = variable length); C =
      * code. factor1 CHECK factor2:start result = position of the first
      * character of factor2 which is not in factor1; CHECKR searches
      * from the right. Indicator 73-74 = error, 75-76 = found.
      * %FOUND = a character was found; MONITOR / ON-ERROR = try, catch.
      * DSPLY = the output the test asserts on; SETON LR = end.
     D C5              S              5
     D V8              S              8    VARYING
     D CNUM            S              5
     D ARR             S              5    DIM(2)
     D DS1             DS
     D  SF                            5
     D N               S              5P 0
     D P               S              5P 0
     D NA              S              5P 0 DIM(4)
     D IND             S              1N
     D M               S             52
      * K01 CHECKR no start, trailing blanks
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5            N                        60
     C                   EVAL      M = 'K01 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K01 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K01 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K02 CHECKR start 5
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5:5          N                        60
     C                   EVAL      M = 'K02 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K02 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K02 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K03 CHECKR start 2
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5:2          N                        60
     C                   EVAL      M = 'K03 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K03 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K03 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K04 CHECKR start 1, comparator ab
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab'          CHECKR    C5:1          N                        60
     C                   EVAL      M = 'K04 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K04 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K04 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K05 CHECKR start in a variable
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 4
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5:P          N                        60
     C                   EVAL      M = 'K05 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K05 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K05 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K06 CHECKR nothing wrong
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECKR    C5            N                        60
     C                   EVAL      M = 'K06 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K06 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K06 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K07 CHECKR nothing wrong, indicator set on before
     C                   EVAL      C5 = 'ab'
     C                   EVAL      *IN60 = *ON
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECKR    C5            N                        60
     C                   EVAL      M = 'K07 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K07 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K07 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K08 CHECKR all blank
     C                   EVAL      C5 = ' '
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5            N                        60
     C                   EVAL      M = 'K08 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K08 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K08 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K09 CHECKR literal base
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    'ab   '       N                        60
     C                   EVAL      M = 'K09 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K09 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K09 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K10 CHECKR literal comparator of 2
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     '0123456789'  CHECKR    '12a45'       N                        60
     C                   EVAL      M = 'K10 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K10 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K10 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K11 CHECKR DS subfield
     C                   EVAL      SF = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    SF            N                        60
     C                   EVAL      M = 'K11 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K11 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K11 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K12 CHECKR array element
     C                   EVAL      ARR(2) = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    ARR(2)        N                        60
     C                   EVAL      M = 'K12 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K12 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K12 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K13 CHECKR whole data structure
     C                   EVAL      SF = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    DS1           N                        60
     C                   EVAL      M = 'K13 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K13 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K13 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K14 CHECKR varying, ab
     C                   EVAL      V8 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'a'           CHECKR    V8            N                        60
     C                   EVAL      M = 'K14 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K14 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K14 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K15 CHECKR varying, trailing blanks
     C                   EVAL      V8 = 'ab   '
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    V8            N                        60
     C                   EVAL      M = 'K15 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K15 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K15 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K16 CHECKR varying, all expected
     C                   EVAL      V8 = 'aa'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'a'           CHECKR    V8            N                        60
     C                   EVAL      M = 'K16 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K16 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K16 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K17 CHECKR varying, empty
     C                   EVAL      V8 = ''
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    V8            N                        60
     C                   EVAL      M = 'K17 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K17 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K17 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K18 CHECKR varying, start over its length
     C                   EVAL      V8 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    V8:5          N                        60
     C                   EVAL      M = 'K18 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K18 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K18 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K19 CHECKR start 6 over length 5
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 6
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5:P          N                        60
     C                   EVAL      M = 'K19 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K19 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K19 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K20 CHECKR start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 0
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5:P          N                        60
     C                   EVAL      M = 'K20 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K20 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K20 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K21 CHECKR result, no indicator
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETON                                            60
     C                   MONITOR
     C     ' '           CHECKR    C5            N
     C                   EVAL      M = 'K21 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K21 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K21 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K22 CHECKR indicator, no result, found
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECKR    C5                                     60
     C                   EVAL      M = 'K22 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K22 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K22 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K23 CHECKR indicator, no result, none wrong
     C                   EVAL      C5 = 'ab'
     C                   EVAL      *IN60 = *ON
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECKR    C5                                     60
     C                   EVAL      M = 'K23 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K23 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K23 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K24 CHECKR with an array as result
     C                   EVAL      C5 = 'a1b2c'
     C                   EVAL      NA = 9
     C                   SETOFF                                           60
     C     'abc'         CHECKR    C5            NA                       60
     C                   EVAL      M = 'K24 <' + %CHAR(NA(1))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(2))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(3))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(4))
     C                   EVAL      M = %TRIMR(M) + ' ' + *IN60 + '>'
     C     M             DSPLY
      * K25 CHECK no start, trailing blanks
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5            N                        60
     C                   EVAL      M = 'K25 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K25 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K25 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K26 CHECK start 5
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5:5          N                        60
     C                   EVAL      M = 'K26 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K26 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K26 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K27 CHECK start 2
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5:2          N                        60
     C                   EVAL      M = 'K27 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K27 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K27 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K28 CHECK start 1, comparator ab
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab'          CHECK     C5:1          N                        60
     C                   EVAL      M = 'K28 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K28 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K28 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K29 CHECK start in a variable
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 4
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5:P          N                        60
     C                   EVAL      M = 'K29 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K29 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K29 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K30 CHECK nothing wrong
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECK     C5            N                        60
     C                   EVAL      M = 'K30 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K30 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K30 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K31 CHECK nothing wrong, indicator set on before
     C                   EVAL      C5 = 'ab'
     C                   EVAL      *IN60 = *ON
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECK     C5            N                        60
     C                   EVAL      M = 'K31 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K31 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K31 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K32 CHECK all blank
     C                   EVAL      C5 = ' '
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5            N                        60
     C                   EVAL      M = 'K32 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K32 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K32 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K33 CHECK literal base
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     'ab   '       N                        60
     C                   EVAL      M = 'K33 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K33 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K33 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K34 CHECK literal comparator of 2
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     '0123456789'  CHECK     '12a45'       N                        60
     C                   EVAL      M = 'K34 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K34 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K34 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K35 CHECK DS subfield
     C                   EVAL      SF = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     SF            N                        60
     C                   EVAL      M = 'K35 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K35 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K35 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K36 CHECK array element
     C                   EVAL      ARR(2) = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     ARR(2)        N                        60
     C                   EVAL      M = 'K36 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K36 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K36 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K37 CHECK whole data structure
     C                   EVAL      SF = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     DS1           N                        60
     C                   EVAL      M = 'K37 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K37 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K37 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K38 CHECK varying, ab
     C                   EVAL      V8 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'a'           CHECK     V8            N                        60
     C                   EVAL      M = 'K38 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K38 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K38 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K39 CHECK varying, trailing blanks
     C                   EVAL      V8 = 'ab   '
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     V8            N                        60
     C                   EVAL      M = 'K39 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K39 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K39 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K40 CHECK varying, all expected
     C                   EVAL      V8 = 'aa'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'a'           CHECK     V8            N                        60
     C                   EVAL      M = 'K40 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K40 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K40 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K41 CHECK varying, empty
     C                   EVAL      V8 = ''
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     V8            N                        60
     C                   EVAL      M = 'K41 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K41 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K41 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K42 CHECK varying, start over its length
     C                   EVAL      V8 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     V8:5          N                        60
     C                   EVAL      M = 'K42 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K42 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K42 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K43 CHECK start 6 over length 5
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 6
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5:P          N                        60
     C                   EVAL      M = 'K43 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K43 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K43 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K44 CHECK start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 0
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5:P          N                        60
     C                   EVAL      M = 'K44 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K44 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K44 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K45 CHECK result, no indicator
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETON                                            60
     C                   MONITOR
     C     ' '           CHECK     C5            N
     C                   EVAL      M = 'K45 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K45 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K45 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K46 CHECK indicator, no result, found
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     ' '           CHECK     C5                                     60
     C                   EVAL      M = 'K46 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K46 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K46 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K47 CHECK indicator, no result, none wrong
     C                   EVAL      C5 = 'ab'
     C                   EVAL      *IN60 = *ON
     C                   EVAL      N = 99
     C                   SETOFF                                           60
     C                   MONITOR
     C     'ab '         CHECK     C5                                     60
     C                   EVAL      M = 'K47 <' + %CHAR(N) + ' ' + *IN60 + '>'
     C                   IF        %FOUND
     C                   EVAL      M = %TRIMR(M) + ' found'
     C                   ENDIF
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K47 <100>'
     C                   ON-ERROR
     C                   EVAL      M = 'K47 <other>'
     C                   ENDMON
     C     M             DSPLY
      * K48 CHECK with an array as result
     C                   EVAL      C5 = 'a1b2c'
     C                   EVAL      NA = 9
     C                   SETOFF                                           60
     C     'abc'         CHECK     C5            NA                       60
     C                   EVAL      M = 'K48 <' + %CHAR(NA(1))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(2))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(3))
     C                   EVAL      M = %TRIMR(M) + ' ' + %CHAR(NA(4))
     C                   EVAL      M = %TRIMR(M) + ' ' + *IN60 + '>'
     C     M             DSPLY
     C                   SETON                                        LR
