      * Saves the state of variables of every kind, then shows it: a
      * contract for the program state that kokos keeps between calls
      * (IMemorySliceStorage, encoded with ValueMapSerializer).
      * Run by MemorySliceContractTest:
      * - first call: CALLS is 0, so the program sets every variable and
      *   ends with SETON RT (not LR): jariko saves the variables of the
      *   activation group CTRMEM as a memory slice.
      * - later call, with that slice loaded: CALLS is 1, so the program
      *   displays every variable with DSPLY, the output the test checks.
      * The slice saved by jariko when this test was written is kept in
      * CTRMEM01.state: it must always load, whatever the internal
      * representation of values becomes.
      * RPG notes: fixed format, H = program options (ACTGRP = activation
      * group), D = declarations (S = standalone, DS = data structure,
      * P = packed, S in the type column = zoned, I/U = integer/unsigned,
      * B = binary, N = indicator, DIM = array), C = code, DSPLY =
      * displayed output, SETON RT/LR = end the call keeping/freeing the
      * variables.
     HACTGRP('CTRMEM')
     DCALLS            S              5  0
     DPKD              S              9  2
     DZND              S              7S 3
     DINT              S             10I 0
     DBIN              S              9B 0
     DUNS              S              5U 0
     DCHR              S             20
     DVAR              S             30    VARYING
     DIND              S              1N
     DARR              S              5  0 DIM(3)
     DCARR             S              4    DIM(2)
     DDS1              DS
     D DSCHR                         10
     D DSZND                          7S 2
     D DSPKD                          9P 3
     D DSINT                         10I 0
     D DSARR                          3S 0 DIM(4)

      * First call: set every variable and keep them (RT)
     C                   IF        CALLS = 0
     C                   EVAL      PKD = -1234567.89
     C                   EVAL      ZND = 1234.567
     C                   EVAL      INT = -123456789
     C                   EVAL      BIN = 987654321
     C                   EVAL      UNS = 65000
     C                   EVAL      CHR = 'HELLO WORLD'
     C                   EVAL      VAR = 'VARYING TEXT'
     C                   EVAL      IND = *ON
     C                   EVAL      ARR(1) = 1
     C                   EVAL      ARR(2) = -22
     C                   EVAL      ARR(3) = 333
     C                   EVAL      CARR(1) = 'AB'
     C                   EVAL      CARR(2) = 'WXYZ'
     C                   EVAL      DSCHR = 'DS CHAR'
     C                   EVAL      DSZND = -12345.67
     C                   EVAL      DSPKD = 123456.789
     C                   EVAL      DSINT = -42
     C                   EVAL      DSARR(1) = 1
     C                   EVAL      DSARR(2) = -2
     C                   EVAL      DSARR(3) = 30
     C                   EVAL      DSARR(4) = -999
     C                   EVAL      CALLS = 1
     C                   SETON                                        RT
     C                   RETURN
     C                   ENDIF
      * Later call: display every variable, then free them (LR)
     C     CALLS         DSPLY
     C     PKD           DSPLY
     C     ZND           DSPLY
     C     INT           DSPLY
     C     BIN           DSPLY
     C     UNS           DSPLY
     C     CHR           DSPLY
     C     VAR           DSPLY
     C     IND           DSPLY
     C     ARR(1)        DSPLY
     C     ARR(2)        DSPLY
     C     ARR(3)        DSPLY
     C     CARR(1)       DSPLY
     C     CARR(2)       DSPLY
     C     DSCHR         DSPLY
     C     DSZND         DSPLY
     C     DSPKD         DSPLY
     C     DSINT         DSPLY
     C     DSARR(1)      DSPLY
     C     DSARR(2)      DSPLY
     C     DSARR(3)      DSPLY
     C     DSARR(4)      DSPLY
     C                   SETON                                        LR
