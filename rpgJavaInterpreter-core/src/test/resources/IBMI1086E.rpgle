      * XLATE with a start out of range: (E) and error indicator (jariko #1086).
      * Run by Ibmi1086Test.startOutOfRange; expected lines: IBM i output.
      *
      * RPG notes: fixed format, D = declarations, C = code. 'from':'to' XLATE
      * source:start result translates source into result. On error, (E) sets
      * %ERROR and an indicator in columns 73-74 sets that indicator (*IN50);
      * the result is left as it is. SETOFF/SETON turn indicators off and on.
      * DSPLY prints the line the test checks: case, result, error flag.
     DM                S             52
     DC3               S              3
     DC5               S              5
     DC6               S              6
     DC10              S             10
     DV3               S             10    VARYING
     DV10              S             10    VARYING
     DN                S              3S 0
     DA                S              5    DIM(3)
     DDS1              DS
     DDSA                             5
     DDSB                             5
     DDS2              DS
     DDSC                            10
      *
      * 09-10: empty source with an explicit start is an error, also for 1.
     C                   EVAL      C10 = '..........'
     C                   EVAL      V3 = ''
     C                   EVAL      N = 1
     C     'abc':'ABC'   XLATE(E)  V3:N          C10
     C                   EVAL      M = '09 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      V3 = ''
     C                   EVAL      N = 2
     C     'abc':'ABC'   XLATE(E)  V3:N          C10
     C                   EVAL      M = '10 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
      *
      * 01-08: start past the end, 0, or on the last position (good).
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 7
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE(E)  C6:N          C10
     C                   EVAL      M = '01 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 0
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE(E)  C6:N          C10
     C                   EVAL      M = '02 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 6
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE(E)  C6:N          C10
     C                   EVAL      M = '03 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 7
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE     C6:N          C10                    50
     C                   EVAL      M = '04 [' + C10 + '] ' + *IN50
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 0
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE     C6:N          C10                    50
     C                   EVAL      M = '05 [' + C10 + '] ' + *IN50
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 6
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE     C6:N          C10                    50
     C                   EVAL      M = '06 [' + C10 + '] ' + *IN50
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 7
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE(EP) C6:N          C10
     C                   EVAL      M = '07 [' + C10 + '] ' + %ERROR
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 7
     C                   SETOFF                                       50
     C     'abc':'ABC'   XLATE(P)  C6:N          C10                    50
     C                   EVAL      M = '08 [' + C10 + '] ' + *IN50
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
      *
      * 11: a successful XLATE sets off the indicator that was on.
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 1
     C                   SETON                                        50
     C     'abc':'ABC'   XLATE     C6:N          C10                    50
     C                   EVAL      M = '11 [' + C10 + '] ' + *IN50
     C     M             DSPLY
     C                   SETON                                        LR
