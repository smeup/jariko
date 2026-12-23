      * MOVE into one element of an integer array subfield (jariko #1008).
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. QUALIFIED: subfields are written
      * as DS.NAME. DIM = array, INZ = initialised.
      * Left out: D02 (MOVEL into an integer element, a data error on IBM i
      * too), D04 (MOVE into a whole integer array subfield).
     D MSG             S             52    VARYING
     D                 DS
     D UA                            10I 0 DIM(3) INZ
     D UT                             2    INZ('ZZ')
     C                   MONITOR
     C                   MOVE      123           UA(1)
     C                   EVAL      MSG = 'D01'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(3))
     C                   EVAL      MSG = MSG + ' ' + UT
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D01 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   MOVE      '99'          UA(3)
     C                   EVAL      MSG = 'D03'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(3))
     C                   EVAL      MSG = MSG + ' ' + UT
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'D03 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                        LR
