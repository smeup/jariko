      * Checks RESET, a DIM data structure and indicators under LIKEDS(...) INZ, for the
      * subfields of jariko issue 980. Run by Ibmi980Test. RESET puts a variable back
      * to its initial value. Expected results are in the comments of each block.
      * structures: DS1 without INZ; DSD an array of 3 structures; DSM a model with
      * an INZ value on an indicator; DSL takes only its layout
     DDS1              DS
     D VY                             4    VARYING INZ DIM(2)
     D VZ                             4    VARYING INZ('ab') DIM(2)
     DDSD              DS                  QUALIFIED DIM(3)
     D V                              4    VARYING INZ DIM(2)
     DDSM              DS                  INZ
     D MN                              N   INZ(*ON)
     DDSL              DS                  LIKEDS(DSM) INZ
     DR                S             60    VARYING
      * A: change the elements, RESET them, expected 0[] and 2[ab]
     C                   EVAL      VY(1) = 'xyz'
     C                   EVAL      VY(2) = 'q'
     C                   EVAL      VZ(1) = 'xyz'
     C                   EVAL      VZ(2) = 'q'
     C                   RESET                   VY
     C                   RESET                   VZ
     C                   MONITOR
     C                   EVAL      R = 'A01 ' + %CHAR(%LEN(VY(1)))
     C                   EVAL      R = R + '[' + VY(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A02 ' + %CHAR(%LEN(VY(2)))
     C                   EVAL      R = R + '[' + VY(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A02 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A03 ' + %CHAR(%LEN(VZ(1)))
     C                   EVAL      R = R + '[' + VZ(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'A04 ' + %CHAR(%LEN(VZ(2)))
     C                   EVAL      R = R + '[' + VZ(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'A04 ERR'
     C                   ENDMON
     C     R             DSPLY
      * B: the same with a RESET of the whole structure, expected 0[] and 2[ab]
     C                   EVAL      VY(1) = 'xyz'
     C                   EVAL      VZ(2) = 'q'
     C                   RESET                   DS1
     C                   MONITOR
     C                   EVAL      R = 'B01 ' + %CHAR(%LEN(VY(1)))
     C                   EVAL      R = R + '[' + VY(1) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B01 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   MONITOR
     C                   EVAL      R = 'B02 ' + %CHAR(%LEN(VZ(2)))
     C                   EVAL      R = R + '[' + VZ(2) + ']'
     C                   ON-ERROR
     C                   EVAL      R = 'B02 ERR'
     C                   ENDMON
     C     R             DSPLY
      * C: the program with the array of structures starts, expected OK
     C                   MONITOR
     C                   EVAL      R = 'C01 ' + 'OK'
     C                   ON-ERROR
     C                   EVAL      R = 'C01 ERR'
     C                   ENDMON
     C     R             DSPLY
      * D: LIKEDS INZ starts from the default of each type, not from the model:
      * expected 0 (indicator off)
     C                   MONITOR
     C                   EVAL      R = 'D03 ' + '' + DSL.MN
     C                   ON-ERROR
     C                   EVAL      R = 'D03 ERR'
     C                   ENDMON
     C     R             DSPLY
      * E: the model keeps its own values
     C                   MONITOR
     C                   EVAL      R = 'E03 ' + '' + MN
     C                   ON-ERROR
     C                   EVAL      R = 'E03 ERR'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
