      * IBMI1094E: CHECK(E) and CHECKR(E) set %ERROR on a bad start, and
      * a VARYING field given a longer value (jariko issue 1094).
      * Run by Ibmi1094Test.checkWithErrorExtender.
      *
      * RPG notes: fixed format; D = declarations (VARYING = variable
      * length); C = code. factor1 CHECK factor2:start result = position
      * of the first character of factor2 not in factor1, indicator 75-76
      * = found. (E) = an error sets %ERROR instead of stopping. MONITOR /
      * ON-ERROR = try, catch. A line shows the result and indicator 60.
      * DSPLY = the output the test asserts on; SETON LR = end.
     D V8              S              8    VARYING
     D C5              S              5
     D N               S              5P 0
     D P               S              5P 0
     D M               S             52
      * K01 CHECK of a VARYING given a longer value
     C                   EVAL      V8 = 'abcdefghij'
     C                   EVAL      N = 99
     C     'abcdefgh'    CHECK     V8            N                        60
     C                   EVAL      M='K01 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
      * K02 CHECK start 9 of that VARYING
     C                   EVAL      N = 99
     C                   EVAL      P = 9
     C                   MONITOR
     C     'abcdefgh'    CHECK     V8:P          N                        60
     C                   EVAL      M='K02 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K02 <100>'
     C     M             DSPLY
     C                   ENDMON
      * K03 CHECKR of a VARYING given a longer value
     C                   EVAL      V8 = 'abcdefghij'
     C                   EVAL      N = 99
     C     'abcdefgh'    CHECKR    V8            N                        60
     C                   EVAL      M='K03 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
      * K04 CHECKR start 9 of that VARYING
     C                   EVAL      N = 99
     C                   EVAL      P = 9
     C                   MONITOR
     C     'abcdefgh'    CHECKR    V8:P          N                        60
     C                   EVAL      M='K04 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   ON-ERROR  00100
     C                   EVAL      M = 'K04 <100>'
     C     M             DSPLY
     C                   ENDMON
      * K05 CHECK(E) bad start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 6
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK(E)  C5:P          N                        60
     C                   EVAL      M='K05 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K05 error'
     C     M             DSPLY
     C                   ENDIF
      * K06 CHECK(E) start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 0
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK(E)  C5:P          N                        60
     C                   EVAL      M='K06 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K06 error'
     C     M             DSPLY
     C                   ENDIF
      * K07 CHECK(E) good start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 1
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK(E)  C5:P          N                        60
     C                   EVAL      M='K07 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K07 error'
     C     M             DSPLY
     C                   ENDIF
      * K08 CHECKR(E) bad start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 6
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR(E) C5:P          N                        60
     C                   EVAL      M='K08 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K08 error'
     C     M             DSPLY
     C                   ENDIF
      * K09 CHECKR(E) start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 0
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR(E) C5:P          N                        60
     C                   EVAL      M='K09 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K09 error'
     C     M             DSPLY
     C                   ENDIF
      * K10 CHECKR(E) good start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      N = 99
     C                   EVAL      P = 1
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR(E) C5:P          N                        60
     C                   EVAL      M='K10 <'+%CHAR(N)+' '+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K10 error'
     C     M             DSPLY
     C                   ENDIF
     C                   SETON                                        LR
