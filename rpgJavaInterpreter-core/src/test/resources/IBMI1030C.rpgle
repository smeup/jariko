      * IBMI1030C: INZ(*ON) and INZ(*OFF) on fields and subfields, and
      * RESET back to them, fill the field (jariko issue 1030).
      * Run by Ibmi1030Test.inzAndReset.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, DS = data structure with its subfields below it,
      * VARYING = string of varying length, DIM = array, INZ = initial
      * value); C = code. *ON and *OFF are the constants '1' and '0'.
      * MOVE and MOVEL copy factor 2 into the result, from the right
      * and from the left ((P) clears the rest first). Each case is in
      * MONITOR, shows its result between [ ] with DSPLY, and has the
      * expected one in its comment.
     D M               S             52
     D INZON           S              4    INZ(*ON)
     D INZV            S              4    INZ(*ON) VARYING
     D DS3             DS
     D  F1                            4    INZ(*ON)
     D  F2                            3    INZ(*OFF)
     D  F3                            2    DIM(2) INZ(*ON)
      * I01 subfield INZ [1111/000/1111]
     C                   MONITOR
     C                   EVAL      F1 = F1
     C                   EVAL      M = 'I01 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I01 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I02 RESET field [1111]
     C                   MONITOR
     C                   EVAL      INZON = 'ab'
     C                   RESET                   INZON
     C                   EVAL      M = 'I02 [' + INZON + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I02 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I03 RESET varying [1111/4]
     C                   MONITOR
     C                   EVAL      INZV = 'ab'
     C                   RESET                   INZV
     C                   EVAL      M = 'I03 [' + INZV + '/' + %CHAR(%LEN(INZV))
     C                             + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I03 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I04 RESET subfield [1111/cd /1111]
     C                   MONITOR
     C                   EVAL      F1 = 'ab'
     C                   EVAL      F2 = 'cd'
     C                   RESET                   F1
     C                   EVAL      M = 'I04 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I04 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I05 RESET subfield off [1111/000/1111]
     C                   MONITOR
     C                   EVAL      F2 = 'cd'
     C                   RESET                   F2
     C                   EVAL      M = 'I05 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I05 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
      * I06 RESET DS [1111/000/1111]
     C                   MONITOR
     C                   EVAL      DS3 = 'zzzzzzzzzzz'
     C                   RESET                   DS3
     C                   EVAL      M = 'I06 [' + F1 + '/' + F2 + '/' + F3(1)
     C                             + F3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      M = 'I06 [*ERROR]'
     C                   ENDMON
     C     M             DSPLY
     C                   SETON                                        LR
