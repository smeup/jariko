      * IN and OUT of data areas, natively. Run by NativeRuntimeTest, with
      * the native runtime off and on and its own data area callbacks: the
      * output and what OUT writes must be the same (expected values in
      * the comments). RPG notes: fixed format, D = declarations, C = code.
      * *DTAARA DEFINE AREA1 S = S is the data area AREA1; IN S = read it
      * into S (the test callback gives R:AREA1); OUT S = write S to it
      * (the test records AREA1=value). 50 in the LO columns of IN = the
      * indicator turned on when IN fails, as for X, which is no data
      * area. EVAL = assignment, *IN50 = indicator 50, FOR = loop, DSPLY =
      * displayed output (what the test checks), SETON LR = end of program.
     DS                S             10
     DX                S             10
     DK                S              3  0
     C     *DTAARA       DEFINE    AREA1         S
     C                   FOR       K = 1 TO 2
      * R:AREA1, then CHANGED written: AREA1=CHANGED (padded to 10)
     C                   IN        S
     C     S             DSPLY
     C                   EVAL      S = 'CHANGED'
     C                   OUT       S
      * X is no data area: IN fails and turns on 50: 1
     C                   EVAL      *IN50 = *OFF
     C                   IN        X                                    50
     C     *IN50         DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
