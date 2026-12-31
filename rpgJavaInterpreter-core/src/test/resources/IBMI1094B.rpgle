      * IBMI1094B: CHECK and CHECKR with an error indicator: a bad start
      * sets it instead of status 00100 (jariko issue 1094).
      * Run by Ibmi1094Test.checkWithErrorIndicator. A line shows the
      * result, indicator 50 (error) and indicator 60 (found).
      *
      * RPG notes: fixed format; D = declarations (S = standalone field,
      * DS = data structure, DIM = array, VARYING = variable length); C =
      * code. factor1 CHECK factor2:start result = position of the first
      * character of factor2 which is not in factor1; CHECKR searches
      * from the right. Indicator 73-74 = error, 75-76 = found.
      * %FOUND = a character was found; MONITOR / ON-ERROR = try, catch.
      * DSPLY = the output the test asserts on; SETON LR = end.
     D C5              S              5
     D N               S              5P 0
     D P               S              5P 0
     D M               S             52
      * K01 CHECK bad start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 6
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *OFF
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK     C5:P          N                      5060
     C                   EVAL      M='K01 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K01 error'
     C     M             DSPLY
     C                   ENDIF
      * K02 CHECK good start, 50 on
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 1
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK     C5:P          N                      5060
     C                   EVAL      M='K02 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K02 error'
     C     M             DSPLY
     C                   ENDIF
      * K03 CHECK start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 0
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *OFF
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECK     C5:P          N                      5060
     C                   EVAL      M='K03 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K03 error'
     C     M             DSPLY
     C                   ENDIF
      * K04 CHECKR bad start
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 6
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *OFF
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR    C5:P          N                      5060
     C                   EVAL      M='K04 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K04 error'
     C     M             DSPLY
     C                   ENDIF
      * K05 CHECKR good start, 50 on
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 1
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR    C5:P          N                      5060
     C                   EVAL      M='K05 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K05 error'
     C     M             DSPLY
     C                   ENDIF
      * K06 CHECKR start 0
     C                   EVAL      C5 = 'ab'
     C                   EVAL      P = 0
     C                   EVAL      N = 99
     C                   EVAL      *IN50 = *OFF
     C                   EVAL      *IN60 = *ON
     C     ' '           CHECKR    C5:P          N                      5060
     C                   EVAL      M='K06 <'+%CHAR(N)+' '+*IN50+*IN60+'>'
     C     M             DSPLY
     C                   IF        %ERROR
     C                   EVAL      M = 'K06 error'
     C     M             DSPLY
     C                   ENDIF
     C                   SETON                                        LR
