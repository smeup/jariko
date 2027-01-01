      * jariko #1103: a data structure as the searched value of a sorted
      * array, compared as its characters. Run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1103Test
      * RPG notes: fixed format; D lines declare, C lines are code. DSPLY is
      * the output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D N               S              5I 0
     D S3              S              3    DIM(4) ASCEND
     D KEY             DS
     D  K1                            1A
     C                   EVAL      S3(1) = 'b'
     C                   EVAL      S3(2) = 'd'
     C                   EVAL      S3(3) = 'f'
     C                   EVAL      S3(4) = 'h'
     C                   EVAL      K1 = 'b'
      * D-1: %LOOKUP(KEY: S3)
      * LOOKUP, LT, LE, GT, GE give 1 0 1 2 1
     C                   EVAL      N = %LOOKUP(KEY: S3)
     C                   EVAL      MSG = 'D-1 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      K1 = 'f'
      * D-2: %LOOKUP(KEY: S3)
      * LOOKUP, LT, LE, GT, GE give 3 2 3 4 3
     C                   EVAL      N = %LOOKUP(KEY: S3)
     C                   EVAL      MSG = 'D-2 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      K1 = 'e'
      * D-3: %LOOKUP(KEY: S3)
      * LOOKUP, LT, LE, GT, GE give 0 2 2 3 3
     C                   EVAL      N = %LOOKUP(KEY: S3)
     C                   EVAL      MSG = 'D-3 ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(KEY: S3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SETON                                        LR
