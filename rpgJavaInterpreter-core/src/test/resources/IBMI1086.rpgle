      * jariko #1086: XLATE without (P) must keep the rest of the result
      * jariko today: fills the rest with blanks, as with (P)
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
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     'abcabc'      C10
     C                   EVAL      M = '01 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     'abcabc':3    C10
     C                   EVAL      M = '02 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE(P)  'abcabc'      C10
     C                   EVAL      M = '03 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE(P)  'abcabc':3    C10
     C                   EVAL      M = '04 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C5 = '.....'
     C     'abc':'ABC'   XLATE     'abcabcab'    C5
     C                   EVAL      M = '05 [' + C5 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     'abcabcabca'  C10
     C                   EVAL      M = '06 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C3 = 'ab'
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     C3            C10
     C                   EVAL      M = '07 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     C6:6          C10
     C                   EVAL      M = '08 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C6 = 'abcabc'
     C                   EVAL      N = 4
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     C6:N          C10
     C                   EVAL      M = '09 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      V3 = 'abc'
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     V3            C10
     C                   EVAL      M = '10 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      V3 = ''
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE     V3            C10
     C                   EVAL      M = '11 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      V3 = ''
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE(P)  V3            C10
     C                   EVAL      M = '12 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = '..........'
     C     'abc':'ABC'   XLATE     'abcabc'      V10
     C                   EVAL      M = '13 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = '..........'
     C     'abc':'ABC'   XLATE(P)  'abcabc'      V10
     C                   EVAL      M = '14 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = '...'
     C     'abc':'ABC'   XLATE     'abcabc'      V10
     C                   EVAL      M = '15 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = '...'
     C     'abc':'ABC'   XLATE(P)  'abcabc'      V10
     C                   EVAL      M = '16 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = ''
     C     'abc':'ABC'   XLATE     'abcabc'      V10
     C                   EVAL      M = '17 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V10 = ''
     C     'abc':'ABC'   XLATE(P)  'abcabc'      V10
     C                   EVAL      M = '18 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      V3 = 'abc'
     C                   EVAL      V10 = '........'
     C     'abc':'ABC'   XLATE     V3            V10
     C                   EVAL      M = '19 [' + V10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = 'abcabc....'
     C     'abc':'ABC'   XLATE     C10           C10
     C                   EVAL      M = '20 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = 'abcabc....'
     C     'abc':'ABC'   XLATE     C10:3         C10
     C                   EVAL      M = '21 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      DSA = 'abc'
     C                   EVAL      DSB = '.....'
     C     'abc':'ABC'   XLATE     DSA           DSB
     C                   EVAL      M = '22 [' + DSB + ']'
     C     M             DSPLY
     C                   EVAL      A(2) = '.....'
     C     'abc':'ABC'   XLATE     'abc'         A(2)
     C                   EVAL      M = '23 [' + A(2) + ']'
     C     M             DSPLY
     C                   EVAL      DSC = '..........'
     C     'abc':'ABC'   XLATE     'abc'         DS2
     C                   EVAL      M = '24 [' + DS2 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C     'abc':'ABC'   XLATE(p)  'abcabc'      C10
     C                   EVAL      M = '25 [' + C10 + ']'
     C     M             DSPLY
     C                   EVAL      C10 = '..........'
     C                   EVAL      N = 6
     C                   EVAL      C6 = 'abcabc'
     C                   MONITOR
     C     'abc':'ABC'   XLATE     C6:N          C10
     C                   EVAL      M = '26 [' + C10 + ']'
     C     M             DSPLY
     C                   ON-ERROR  00100
     C                   EVAL      M = '26 error 00100'
     C     M             DSPLY
     C                   ON-ERROR  *PROGRAM : *FILE
     C                   EVAL      M = '26 other error'
     C     M             DSPLY
     C                   ENDMON
     C                   EVAL      C10 = '..........'
     C                   EVAL      N = 7
     C                   EVAL      C6 = 'abcabc'
     C                   MONITOR
     C     'abc':'ABC'   XLATE     C6:N          C10
     C                   EVAL      M = '27 [' + C10 + ']'
     C     M             DSPLY
     C                   ON-ERROR  00100
     C                   EVAL      M = '27 error 00100'
     C     M             DSPLY
     C                   ON-ERROR  *PROGRAM : *FILE
     C                   EVAL      M = '27 other error'
     C     M             DSPLY
     C                   ENDMON
     C                   EVAL      C10 = '..........'
     C                   EVAL      N = 0
     C                   EVAL      C6 = 'abcabc'
     C                   MONITOR
     C     'abc':'ABC'   XLATE     C6:N          C10
     C                   EVAL      M = '28 [' + C10 + ']'
     C     M             DSPLY
     C                   ON-ERROR  00100
     C                   EVAL      M = '28 error 00100'
     C     M             DSPLY
     C                   ON-ERROR  *PROGRAM : *FILE
     C                   EVAL      M = '28 other error'
     C     M             DSPLY
     C                   ENDMON
     C                   SETON                                        LR
