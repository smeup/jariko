      * XLATE keeps the current length of its result field (jariko #1086).
      * Run by Ibmi1086Test.resultKeepsItsLength; expected lines: IBM i output.
      *
      * RPG notes: fixed format, D = declarations, C = code. 'from':'to' XLATE
      * source:start result translates source from position start (default 1)
      * into result. (P) blanks the rest of result. VARYING = variable length.
      * DSPLY prints the line the test checks, SETON LR ends the program.
      * Each case fills the result with dots, to show what XLATE keeps.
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
      * 01-04: source shorter than the result, without and with (P), from the
      * start and from position 3. Without (P) the dots stay.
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
      *
      * 05-09: longer source (cut), same length, fixed source with a blank,
      * start on the last position or computed.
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
      *
      * 10-12: varying source, also empty: without (P) nothing changes.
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
      *
      * 13-19: a varying result keeps its current length: an empty one stays
      * empty, a short one cuts the translation.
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
      *
      * 20-25: source = result, data structure subfield, array element or
      * whole data structure; (p) in lower case.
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
      *
      * 26-28: a start on the last position is good; past it, or 0, is status
      * 00100, caught here by MONITOR.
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
